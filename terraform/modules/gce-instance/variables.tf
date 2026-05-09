variable "name" {
  type        = string
  description = "Friendly name for the GCE instance."
}

variable "machine_type" {
  type        = string
  description = "GCE machine type."
}

variable "disk_size" {
  type        = number
  description = "Size of the boot disk in GB."
  default     = 10
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the GCE instance."
  default     = {}
}