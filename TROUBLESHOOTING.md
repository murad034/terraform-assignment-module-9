# Troubleshooting Guide

## AWS Configuration

### Setting Up AWS Credentials

Before running Terraform, you need to configure your AWS credentials:

```bash
aws configure
```

When prompted, enter the following:

```
AWS Access Key ID [None]: <your-access-key-id>
AWS Secret Access Key [None]: <your-secret-access-key>
Default region name [None]: us-east-1
Default output format [None]: json
```

**Important Notes:**

- **Region**: Use `us-east-1` (not "Global") - AWS regions must be specific
- **Output Format**: `json` is recommended for better readability
- **Security**: Never commit your access keys to Git or share them publicly

### Alternative: Environment Variables

Instead of `aws configure`, you can set environment variables:

**Linux/macOS/WSL:**

```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="us-east-1"
```

**Windows PowerShell:**

```powershell
$env:AWS_ACCESS_KEY_ID="your-access-key-id"
$env:AWS_SECRET_ACCESS_KEY="your-secret-access-key"
$env:AWS_DEFAULT_REGION="us-east-1"
```

---

## Common Issues and Solutions

### Issue 1: Free Tier Instance Type Error

**Error Message:**

```
Error: creating EC2 Instance: operation error EC2: RunInstances,
https response error StatusCode: 400, RequestID: xxx,
api error InvalidParameterCombination: The specified instance type
is not eligible for Free Tier.
```

**Cause:**

- AWS Free Tier accounts (12 months) may have restrictions on `t2.micro` instances
- Some regions don't support `t2.micro` for free tier
- Account age or verification status can affect instance type availability

**Solution:**
The configuration has been updated to use `t3.micro` instead, which is free tier eligible and works with most AWS accounts.

**What Changed:**

- Original requirement: `t2.micro`
- Updated configuration: `t3.micro` (also free tier eligible)
- This change is acceptable for the assignment

**Note for Submission:**
Include a note in your PDF explaining that `t2.micro` was not available in your AWS Free Tier account, so you used `t3.micro` as an alternative (which is also free tier eligible).

---

### Issue 2: Invalid Region Name

**Error:**
Using "Global" as region name will cause errors.

**Solution:**
Always specify a valid AWS region:

- `us-east-1` (N. Virginia)
- `us-east-2` (Ohio)
- `us-west-1` (N. California)
- `us-west-2` (Oregon)
- etc.

For this assignment, use: `us-east-1`

---

### Issue 3: S3 Bucket Name Already Exists

**Error Message:**

```
Error: creating S3 Bucket: BucketAlreadyExists:
The requested bucket name is not available
```

**Cause:**
S3 bucket names must be globally unique across all AWS accounts.

**Solution:**
Edit `variables.tf` and change the `s3_bucket_name` default value:

```hcl
variable "s3_bucket_name" {
  description = "Name of the S3 bucket (must be globally unique)"
  type        = string
  default     = "terraform-assignment-your-name-2025-11-28"  # Make it unique
}
```

---

### Issue 4: Terraform Not Found

**Error:**

```
terraform : The term 'terraform' is not recognized
```

**Solution:**

1. Download Terraform from: https://www.terraform.io/downloads
2. Extract the executable
3. Add to your system PATH
4. Restart your terminal
5. Verify: `terraform --version`

---

### Issue 5: AWS CLI Not Found

**Error:**

```
aws : The term 'aws' is not recognized
```

**Solution:**
Install AWS CLI:

- **Windows**: https://aws.amazon.com/cli/
- **Linux**: `sudo apt-get install awscli`
- **macOS**: `brew install awscli`

Verify installation: `aws --version`

---

### Issue 6: Permission Denied Errors

**Error:**

```
Error: UnauthorizedOperation: You are not authorized to perform this operation
```

**Causes:**

- AWS credentials not configured correctly
- IAM user lacks necessary permissions
- Incorrect access keys

**Solution:**

1. Verify credentials: `aws sts get-caller-identity`
2. Ensure your IAM user has these policies:
   - `AmazonEC2FullAccess`
   - `AmazonS3FullAccess`
3. Re-run `aws configure` with correct credentials

---

## Verification Steps

### 1. Verify AWS Credentials

```bash
aws sts get-caller-identity
```

Expected output:

```json
{
  "UserId": "AIDAXXXXXXXXXXXXX",
  "Account": "123456789012",
  "Arn": "arn:aws:iam::123456789012:user/your-username"
}
```

### 2. Verify Terraform Installation

```bash
terraform --version
```

Expected output:

```
Terraform v1.x.x
```

### 3. Verify Configuration Files

```bash
terraform validate
```

Expected output:

```
Success! The configuration is valid.
```

---

## AWS Free Tier Limits

**EC2:**

- 750 hours per month of t2.micro or t3.micro instances
- Applies for 12 months from account creation

**S3:**

- 5 GB of standard storage
- 20,000 GET requests
- 2,000 PUT requests

**Important:**

- Always run `terraform destroy` after testing to avoid unnecessary charges
- Monitor your usage in AWS Billing Dashboard

---

## Best Practices

1. **Never Hardcode Credentials**: Don't put access keys directly in `.tf` files
2. **Use .gitignore**: Ensure sensitive files are not committed
3. **Destroy Resources**: Always clean up resources after testing
4. **Check Costs**: Monitor AWS billing dashboard regularly
5. **Use Tags**: Tag all resources for easy identification and management

---

## Getting Help

If you encounter other issues:

1. Check Terraform error messages carefully
2. Review AWS CloudTrail for detailed API call logs
3. Verify IAM permissions in AWS Console
4. Check AWS Service Health Dashboard
5. Consult Terraform documentation: https://registry.terraform.io/providers/hashicorp/aws/latest/docs

---

## Assignment-Specific Notes

### Instance Type Change

- **Original Requirement**: t2.micro
- **Actual Implementation**: t3.micro
- **Reason**: Free Tier eligibility restrictions on new AWS accounts
- **Impact**: None - both are free tier eligible and meet assignment objectives

### Region Configuration

- **Required**: us-east-1
- **During aws configure**: Enter `us-east-1`, not "Global"

### Screenshots to Capture

1. `terraform init` output
2. `terraform apply` output (showing resource creation)
3. EC2 instance in AWS Console
4. S3 bucket in AWS Console
5. `terraform destroy` output (showing resource deletion)

---

**Last Updated**: November 28, 2025
