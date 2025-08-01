# 🪣 AWS S3 Buckets with Terraform

> **Simple S3 bucket deployment for learning and development**

[![Terraform](https://img.shields.io/badge/Terraform-1.0+-623CE4?logo=terraform&logoColor=white)](https://terraform.io)
[![AWS](https://img.shields.io/badge/AWS-S3-FF9900?logo=amazon-aws&logoColor=white)](https://aws.amazon.com/s3/)

## 🏗️ Architecture

```
┌─────────────┐    ┌─────────────────────┐    ┌─────────────────────┐
│   Terraform │───▶│   Primary Bucket    │    │  Secondary Bucket   │
│   Deploy    │    │  (my-tf-bucket-1)   │    │  (my-tf-bucket-2)   │
└─────────────┘    └─────────────────────┘    └─────────────────────┘
```

## 📋 Resources Created

- **Primary S3 Bucket** - Main storage bucket with tags
- **Secondary S3 Bucket** - Additional bucket for backup/testing
- **Resource Tags** - Environment and name tags for organization

## 🚀 Quick Deploy

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Deploy (you'll be prompted for values):**
   ```bash
   terraform apply
   ```
   
   **Alternative - Use variable file:**
   ```bash
   cp variable.tf.example variable.tf
   # Edit variable.tf with your values, then:
   terraform apply
   ```

3. **View created buckets:**
   ```bash
   terraform output
   ```

## ⚙️ Configuration

### Required Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `access_key` | AWS Access Key ID | `AKIAIOSFODNN7EXAMPLE` |
| `secret_key` | AWS Secret Access Key | `wJalrXUtnFEMI/K7MDENG...` |
| `region` | AWS region | `ap-south-1` |
| `primary_bucket_name` | Primary bucket name | `my-company-data-2024` |
| `secondary_bucket_name` | Secondary bucket name | `my-company-backup-2024` |
| `environment` | Environment tag | `dev`, `staging`, `prod` |

### 🎯 Important Notes

- **Bucket names must be globally unique** across all AWS accounts
- **Use lowercase letters, numbers, and hyphens only**
- **Avoid dots and underscores** in bucket names

## 📊 What You'll Get

After deployment:
- **2 S3 buckets** ready for file storage
- **Bucket ARNs** for IAM policies and integrations
- **Tagged resources** for easy management
- **Regional deployment** in your specified AWS region

## 🔍 Testing Your Buckets

```bash
# Upload a test file
echo "Hello S3!" > test.txt
aws s3 cp test.txt s3://YOUR_PRIMARY_BUCKET/

# List bucket contents
aws s3 ls s3://YOUR_PRIMARY_BUCKET/

# Download the file
aws s3 cp s3://YOUR_PRIMARY_BUCKET/test.txt downloaded.txt
```

## 📁 Files

- `main.tf` - S3 bucket resources
- `variable.tf.example` - Configuration template
- `output.tf` - Bucket names and ARNs
- `.gitignore` - Security exclusions

## 💰 Cost

**Free Tier Usage:**
- **5 GB storage** - Free for 12 months
- **20,000 GET requests** - Free monthly
- **2,000 PUT requests** - Free monthly

**Estimated Cost: $0/month** (within free tier limits)

## 🎯 Use Cases

- **File Storage** - Store application files and documents
- **Backup** - Backup important data and configurations
- **Static Assets** - Host images, CSS, and JavaScript files
- **Data Archive** - Long-term storage of logs and records

## 🧹 Cleanup

```bash
# Empty buckets first (required)
aws s3 rm s3://YOUR_PRIMARY_BUCKET --recursive
aws s3 rm s3://YOUR_SECONDARY_BUCKET --recursive

# Destroy infrastructure
terraform destroy
```

---

**⭐ Simple S3 setup perfect for learning AWS storage fundamentals!**