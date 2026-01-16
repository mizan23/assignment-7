output "ec2_instance_id" {
  description = "EC2 Instance ID created by Terraform"
  value       = module.ec2_instance.instance_id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.ec2_instance.public_ip
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket created by Terraform"
  value       = aws_s3_bucket.assignment_bucket.bucket
}
