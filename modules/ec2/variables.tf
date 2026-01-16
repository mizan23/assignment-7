# EC2 Module - Variables
# This module creates an EC2 instance with userdata for BMI Health Tracker


variable "instance_name" {

    description = "Name tag for the EC2 instance"
    type = string 
}

variable "ami_id" {
    description = "AMI ID"
    type = string
}

variable "instance_type" {
    description = "Instance type"
    type = string
}

variable "key_name" {
    description = "Name of SSH key"
    type = string
  
}

variable "subnet_id" {
    description = "Subnet ID"
    type = string
  
}

variable "vpc_security_group_ids" {
  type = list(string)
}

variable "associate_public_ip_address" {
    description = "Public IP"
    type= bool
    default = true
  
}

