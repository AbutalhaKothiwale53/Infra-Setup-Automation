variable "name" {
  type        = string
  description = "Friendly name for the EC2 instance."
}

variable "ami" {
  type        = string
  description = "AMI ID used for the EC2 instance."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
}

variable "storage_size" {
  type        = number
  description = "Size of the EBS root volume in GB."
  default     = 10
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the EC2 instance."
  default     = {}
}
