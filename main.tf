# Data source to get the latest Ubuntu 22.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 Instance
resource "aws_instance" "terraform_ec2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  
  # Tenancy set to default to avoid free tier restrictions
  tenancy = "default"

  tags = merge(
    var.project_tags,
    {
      Name = "TerraformAssignment-EC2"
    }
  )
}

# S3 Bucket
resource "aws_s3_bucket" "terraform_bucket" {
  bucket = var.s3_bucket_name

  tags = merge(
    var.project_tags,
    {
      Name = "TerraformAssignment-S3"
    }
  )
}

# S3 Bucket Versioning (Best Practice)
resource "aws_s3_bucket_versioning" "terraform_bucket_versioning" {
  bucket = aws_s3_bucket.terraform_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# S3 Bucket Server-Side Encryption (Best Practice)
resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_bucket_encryption" {
  bucket = aws_s3_bucket.terraform_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block Public Access for S3 Bucket (Best Practice)
resource "aws_s3_bucket_public_access_block" "terraform_bucket_pab" {
  bucket = aws_s3_bucket.terraform_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
