provider "aws" {
  region  = "us-east-1"
  profile = "mizan"
}

resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "terraform-assignment-mizan"

  tags = {
    Name = "TerraformAssignment"
  }
}
