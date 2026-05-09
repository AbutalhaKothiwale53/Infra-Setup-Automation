output "instance_name" {
  description = "The GCE instance name."
  value       = google_compute_instance.this.name
}

output "external_ip" {
  description = "The external IP address of the GCE instance."
  value       = google_compute_instance.this.network_interface[0].access_config[0].nat_ip
}