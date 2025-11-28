# Terraform Assignment: EC2 and S3 Resource Lifecycle

This project demonstrates provisioning and destroying AWS resources using Terraform.

## 📋 Assignment Overview

- **Module**: Module 9 - OSTAD DevOps Course
- **Objective**: Use Terraform to provision and clean up AWS resources
- **Resources**: EC2 Instance (t3.micro) and S3 Bucket
- **Note**: Originally required t2.micro, but using t3.micro due to Free Tier restrictions

> ⚠️ **Troubleshooting?** See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for AWS configuration help and common issues.

## 🏗️ Resources Created

1. **EC2 Instance**

   - Type: t3.micro (free tier eligible)
   - Region: us-east-1
   - AMI: Latest Ubuntu 22.04 LTS
   - Tags: Name = "TerraformAssignment-EC2"

2. **S3 Bucket**
   - Unique name with date suffix
   - Versioning enabled
   - Server-side encryption enabled
   - Public access blocked
   - Tags: Name = "TerraformAssignment-S3"

## 📁 Project Structure

```
terraform-assignment-module-9/
├── provider.tf        # AWS provider configuration
├── variables.tf       # Variable definitions
├── main.tf           # Main resource definitions (EC2 & S3)
├── outputs.tf        # Output values
├── .gitignore        # Git ignore file
└── README.md         # This file
```

## 🚀 Step-by-Step Instructions

### Prerequisites

1. **Install Terraform** ([Download here](https://www.terraform.io/downloads))
2. **Configure AWS credentials** using AWS CLI:

   ```bash
   aws configure
   ```

   Enter the following when prompted:

   ```
   AWS Access Key ID [None]: <your-access-key-id>
   AWS Secret Access Key [None]: <your-secret-access-key>
   Default region name [None]: us-east-1
   Default output format [None]: json
   ```

   > 📖 **Important**: Use `us-east-1` for region (not "Global"). See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for detailed AWS setup instructions.

### Step 1: Initialize Terraform

```powershell
terraform init
```

**What this does**: Downloads the AWS provider plugin and initializes the working directory.

📸 **Screenshot Required**: Capture the terminal output showing successful initialization.

---

### Step 2: Review the Execution Plan

```powershell
terraform plan
```

**What this does**: Shows what resources will be created without actually creating them.

---

### Step 3: Apply the Configuration

```powershell
terraform apply
```

- Type `yes` when prompted to confirm
- Wait for resources to be created

📸 **Screenshot Required**: Capture the terminal output showing successful resource creation.

---

### Step 4: Verify Resources in AWS Console

1. **EC2 Instance**:

   - Navigate to EC2 Dashboard → Instances
   - Verify instance with tag "TerraformAssignment-EC2"

   📸 **Screenshot Required**: EC2 instance in AWS Console

2. **S3 Bucket**:

   - Navigate to S3 Dashboard → Buckets
   - Verify bucket with tag "TerraformAssignment-S3"

   📸 **Screenshot Required**: S3 bucket in AWS Console

---

### Step 5: View Outputs

```powershell
terraform output
```

**What this shows**: Resource IDs, ARNs, and other useful information.

---

### Step 6: Destroy Resources

```powershell
terraform destroy
```

- Type `yes` when prompted to confirm
- Wait for all resources to be destroyed

📸 **Screenshot Required**: Capture the terminal output showing successful resource destruction.

---

## 📸 Required Screenshots for Submission

1. ✅ Terminal showing `terraform apply` execution
2. ✅ EC2 instance in AWS Console
3. ✅ S3 bucket in AWS Console
4. ✅ Terminal showing successful `terraform destroy`
5. ✅ Code snippets of .tf files (or this README with file contents)

## 🏷️ Bonus Feature Implemented

All resources include comprehensive tags:

- `Name` = "TerraformAssignment"
- `Project` = "OSTAD-DevOps-Module-9"
- `Environment` = "Learning"
- `ManagedBy` = "Terraform"

## 📝 Configuration Files

### provider.tf

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.0"
}

provider "aws" {
  region = var.aws_region
}
```

### main.tf (Key Resources)

- EC2 Instance with dynamic AMI lookup
- S3 Bucket with versioning, encryption, and public access blocking
- Proper tagging for all resources

## ⚠️ Important Notes

1. **Instance Type Change**: Configuration uses `t3.micro` instead of `t2.micro` due to AWS Free Tier restrictions on newer accounts. Both are free tier eligible. Include this note in your assignment submission.

2. **AWS Region**: When running `aws configure`, use `us-east-1` (not "Global"). See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for details.

3. **S3 Bucket Name**: The bucket name in `variables.tf` includes a date suffix. If this name is already taken, modify the `s3_bucket_name` variable to use a unique name.

4. **AWS Credentials**: Ensure your AWS credentials are properly configured before running Terraform commands.

5. **Cost**: t3.micro instances are covered under AWS Free Tier, but ensure you destroy resources after testing to avoid charges.

6. **Security**: Never commit AWS credentials to Git or share them publicly.

## 🔧 Customization

To customize the configuration:

1. Edit `variables.tf` to change default values
2. Or create a `terraform.tfvars` file:
   ```hcl
   aws_region      = "us-east-1"
   instance_type   = "t2.micro"
   s3_bucket_name  = "your-unique-bucket-name"
   ```

## 📚 Additional Resources

- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - AWS setup and common issues
- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform CLI Commands](https://www.terraform.io/cli/commands)
- [AWS EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)

## ✅ Completion Checklist

- [ ] Terraform installed and verified
- [ ] AWS credentials configured
- [ ] `terraform init` executed successfully
- [ ] `terraform apply` executed successfully
- [ ] EC2 instance verified in AWS Console
- [ ] S3 bucket verified in AWS Console
- [ ] Screenshots captured
- [ ] `terraform destroy` executed successfully
- [ ] All screenshots compiled in PDF
- [ ] Code snippets included in PDF
- [ ] PDF submitted

---

**Author**: OSTAD DevOps Student  
**Date**: November 28, 2025  
**Assignment**: Terraform Module 9 - EC2 and S3 Resource Lifecycle
