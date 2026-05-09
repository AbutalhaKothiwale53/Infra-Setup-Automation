output "instance_id" {
  description = "The EC2 instance ID created by this module."
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "The public IP address assigned to the EC2 instance."
  value       = aws_instance.this.public_ip
}
