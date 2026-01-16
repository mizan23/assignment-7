# Main Terraform Configuration 

terraform {
  required_version = ">=1.0"

  required_providers {
    

    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket  = "terraform-assignment-mizan"
    key     = "state/terraform.tfstate"
    region  = "us-east-1"
    profile = "mizan"
  }
}


# Provider Configuration with Named Profile

provider "aws" {
    

    region = var.aws_region
    profile = var.aws_profile


    default_tags    {
        tags = {
            project = "TerraformAssignment"
            Environment = var.environment
            ManagedBy = "Terraform"
        }
    }
  
}


# EC2 Instance Module

module "ec2_instance" {
    source = "./modules/ec2"

    # Instance configuration
    instance_name = var.instance_name
    instance_type = var.instance_type
    ami_id = var.ami_id
    key_name = var.key_name

    # Network configuration
    subnet_id = var.subnet_id
    vpc_security_group_ids = var.vpc_security_group_ids
    associate_public_ip_address = true
}

resource "aws_s3_bucket" "assignment_bucket" {
  bucket = var.s3_bucket_name

  tags = {
    Name = "TerraformAssignment"
  }
}