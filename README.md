# Terraform Multi-Cloud Automation

This repository contains a Terraform-based multi-cloud compute automation workflow supporting AWS EC2 and GCP GCE instances, designed for LocalStack testing and GitHub Actions on a self-hosted runner.

## Repository Structure

- `/terraform`: root Terraform configuration files
- `/terraform/modules`: reusable Terraform modules
  - `ec2-instance/`: AWS EC2 instance module
  - `gce-instance/`: GCP Compute Engine instance module
- `/.github/workflows`: GitHub Actions workflows for PR plan and main apply
- `/scripts`: helper scripts for local development and PR creation
- `docker-compose.yml`: LocalStack service definition for local AWS testing
- `terraform.tfvars`: example variable values for customization

## Terraform Configuration

### Provider Selection

Set the `cloud_provider` variable in `terraform.tfvars` to either `"aws"` or `"gcp"`:

```hcl
cloud_provider = "aws"  # or "gcp"
```

### Compute Parameters

Customize compute resources via `terraform.tfvars`:

- `compute_name`: Instance name
- `compute_type`: Instance type (AWS: `t2.micro`, GCP: `e2-micro`)
- `storage_size`: Storage size in GB

### AWS Setup (LocalStack)

For AWS testing:

1. Start LocalStack: `docker compose up -d`
2. Use default LocalStack credentials in `terraform.tfvars`
3. Run Terraform commands

### GCP Setup

For GCP testing:

1. Create a GCP project and enable Compute Engine API
2. Create a service account with compute instance admin role
3. Download service account key JSON
4. Set `GOOGLE_APPLICATION_CREDENTIALS` environment variable or update provider config
5. Update `gcp_project_id` in `terraform.tfvars`

## Local Setup

### 1. Start LocalStack (for AWS testing)

From the repository root:

```bash
docker compose up -d
```

Confirm LocalStack is running:

```bash
docker compose ps
```

LocalStack exposes AWS endpoints on `http://localhost:4566`.

### 2. Register a GitHub Self-Hosted Runner on Windows

#### Prerequisites

- Windows 10/11 with PowerShell
- Docker Desktop installed and running
- Git installed
- GitHub CLI (`gh`) installed (optional, for PR creation)
- Administrator privileges for runner setup

#### Step-by-Step Setup

1. **Open GitHub Repository Settings**
   - Go to your GitHub repo: `https://github.com/<username>/<repo>`
   - Click `Settings` → `Actions` → `Runners`
   - Click `Add runner` → Select `Self-hosted`
   - Choose `Windows` as the operating system

2. **Download and Configure Runner**
   - Copy the download command from GitHub (it will look like this):
     ```powershell
     Invoke-WebRequest -Uri https://github.com/actions/runner/releases/download/v2.304.0/actions-runner-win-x64-2.304.0.zip -OutFile runner.zip
     ```
   - Open PowerShell as Administrator
   - Create a directory for the runner:
     ```powershell
     mkdir C:\actions-runner
     cd C:\actions-runner
     ```
   - Download the runner:
     ```powershell
     Invoke-WebRequest -Uri https://github.com/actions/runner/releases/download/v2.304.0/actions-runner-win-x64-2.304.0.zip -OutFile runner.zip
     ```
   - Extract the zip:
     ```powershell
     Expand-Archive runner.zip -DestinationPath .
     ```

3. **Configure the Runner**
   - Run the config command from GitHub (replace `<REPO_URL>` and `<TOKEN>`):
     ```powershell
     .\config.cmd --url https://github.com/<username>/<repo> --token <YOUR_TOKEN>
     ```
     - When prompted for runner name, enter something like `windows-self-hosted`
     - When prompted for labels, add `self-hosted,windows` (press Enter for default)
     - When prompted to run as service, choose `Y` for automatic startup

4. **Install as Windows Service**
   - Run the install command:
     ```powershell
     .\svc-install.ps1
     ```
   - Start the service:
     ```powershell
     .\svc-start.ps1
     ```

5. **Verify Runner Status**
   - In GitHub: Settings → Actions → Runners
   - Your runner should show as `Online`
   - Check Windows Services: Look for `GitHub Actions Runner` service running

6. **Test the Runner**
   - Create a simple workflow or push a change to trigger the existing workflows
   - Check the Actions tab in GitHub to see if jobs run on your Windows machine

#### Troubleshooting

- **Runner not connecting**: Ensure firewall allows outbound connections to GitHub
- **Docker not accessible**: Make sure Docker Desktop is running and user has permissions
- **Service fails to start**: Run PowerShell as Administrator for all commands
- **Token expired**: Generate a new token from GitHub runner settings

## Terraform Workflow

### Plan (Pull Request)

- Triggers on PR events
- Runs a Docker container with the Terraform CLI
- Mounts source code as read-only
- Copies files into a writable temporary workspace inside the container
- Executes `terraform init` and `terraform plan`

### Apply (Merge to `main`)

- Triggers on `push` to `main`
- Uses a Docker container with read-only source mount
- Executes `terraform init` and `terraform apply -auto-approve`
- Does not expose `terraform destroy`

## Scripts

### Create a feature branch and PR

```bash
bash ./scripts/git-commit-push.sh "Add multi-cloud support"
```

The script will:

- create a new feature branch
- stage changed files
- commit with your message
- push the branch
- open a GitHub PR using `gh pr create`

### Start LocalStack helper

```bash
bash ./scripts/localstack-start.sh
```

## Notes

- The workflows use `runs-on: self-hosted` so execution happens on your Windows machine
- Docker containers mount `terraform/` as `:ro` and copy into a writable temp workspace
- LocalStack is used for AWS testing; GCP requires real credentials for actual deployment
- Switch providers by changing `cloud_provider` in `terraform.tfvars`
- The repo source is mounted read-only inside Docker containers for security
- Destroy operations are intentionally omitted from CI
