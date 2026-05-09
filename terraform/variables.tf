variable "cloud_provider" {
  type        = string
  description = "Cloud provider to use: 'aws' or 'gcp'"
  default     = "aws"
  validation {
    condition     = contains(["aws", "gcp"], var.cloud_provider)
    error_message = "Cloud provider must be 'aws' or 'gcp'."
  }
}

# AWS Variables
variable "aws_access_key" {
  type    = string
  default = "test"
}

variable "aws_secret_key" {
  type    = string
  default = "test"
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# GCP Variables
variable "gcp_project_id" {
  type    = string
  default = "my-gcp-project"
}

variable "gcp_region" {
  type    = string
  default = "us-central1"
}

variable "gcp_zone" {
  type    = string
  default = "us-central1-a"
}

# Compute Variables
variable "compute_name" {
  type        = string
  description = "Name of the compute instance"
  default     = "my-compute-instance"
}

variable "compute_type" {
  type        = string
  description = "Compute instance type (AWS: t2.micro, GCP: e2-micro)"
  default     = "t2.micro"
}

variable "storage_size" {
  type        = number
  description = "Storage size in GB"
  default     = 10
}

variable "resource_tags" {
  type    = map(string)
  default = {
    Environment = "localstack"
    ManagedBy   = "terraform"
  }
}
