resource "aws_instance" "this" {
  ami           = var.ami
  instance_type = var.instance_type

  root_block_device {
    volume_size = var.storage_size
    volume_type = "gp2"
  }

  tags = merge({ Name = var.name }, var.tags)
}
