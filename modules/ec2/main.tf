# EC2 Module - Main Configuration
# Creates an EC2 instance with userdata for automated deployment


# Create the EC2 instance

resource "aws_instance" "this" {

  ami                         = var.ami_id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids       = var.vpc_security_group_ids
  associate_public_ip_address  = var.associate_public_ip_address

  tags = {
    Name = var.instance_name
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 12
    delete_on_termination = true

    tags = {
      Name = "${var.instance_name}-root-volume"
    }
  }
}

