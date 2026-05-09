# Cloud Provider Selection
cloud_provider = "aws"  # Change to "gcp" for Google Cloud

# AWS Specific (ignored if cloud_provider != "aws")
aws_access_key = "test"
aws_secret_key = "test"
aws_region     = "us-east-1"

# GCP Specific (ignored if cloud_provider != "gcp")
gcp_project_id = "my-gcp-project"
gcp_region     = "us-central1"
gcp_zone       = "us-central1-a"

# Compute Configuration
compute_name   = "my-compute-instance"
compute_type   = "t2.micro"  # AWS: t2.micro, GCP: e2-micro
storage_size   = 20  # GB

# Resource Tags
resource_tags = {
  Environment = "localstack"
  ManagedBy   = "terraform"
  Owner       = "user"
}