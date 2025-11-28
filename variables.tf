variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket (must be globally unique)"
  type        = string
  default     = "terraform-assignment-bucket-2025-11-28"
}

variable "project_tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Name        = "TerraformAssignment"
    Project     = "OSTAD-DevOps-Module-9"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
