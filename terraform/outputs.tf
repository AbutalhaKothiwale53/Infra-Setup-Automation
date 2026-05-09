# AWS Outputs
output "aws_instance_id" {
  description = "The AWS EC2 instance ID."
  value       = var.cloud_provider == "aws" ? module.aws_ec2_instance[0].instance_id : null
}

output "aws_instance_public_ip" {
  description = "The public IP address of the AWS EC2 instance."
  value       = var.cloud_provider == "aws" ? module.aws_ec2_instance[0].public_ip : null
}

# GCP Outputs
output "gcp_instance_name" {
  description = "The GCP compute instance name."
  value       = var.cloud_provider == "gcp" ? module.gcp_compute_instance[0].instance_name : null
}

output "gcp_instance_external_ip" {
  description = "The external IP address of the GCP compute instance."
  value       = var.cloud_provider == "gcp" ? module.gcp_compute_instance[0].external_ip : null
}
