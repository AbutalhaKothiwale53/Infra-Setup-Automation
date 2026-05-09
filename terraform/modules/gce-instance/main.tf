resource "google_compute_instance" "this" {
  name         = var.name
  machine_type = var.machine_type
  zone         = data.google_compute_zones.available.names[0]

  boot_disk {
    initialize_params {
      size  = var.disk_size
      type  = "pd-standard"
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {
      // Ephemeral public IP
    }
  }

  tags = values(var.tags)
}

data "google_compute_zones" "available" {
  region = var.region
}

variable "region" {
  type    = string
  default = "us-central1"
}