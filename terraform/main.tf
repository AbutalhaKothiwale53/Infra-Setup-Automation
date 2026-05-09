# AWS EC2 Instance
module "aws_ec2_instance" {
  count = var.cloud_provider == "aws" ? 1 : 0

  source        = "./modules/ec2-instance"
  name          = var.compute_name
  ami           = "ami-00000000"  # LocalStack compatible AMI
  instance_type = var.compute_type
  storage_size  = var.storage_size
  tags          = var.resource_tags
}

# GCP Compute Instance
module "gcp_compute_instance" {
  count = var.cloud_provider == "gcp" ? 1 : 0

  source       = "./modules/gce-instance"
  name         = var.compute_name
  machine_type = var.compute_type
  disk_size    = var.storage_size
  tags         = var.resource_tags
}
