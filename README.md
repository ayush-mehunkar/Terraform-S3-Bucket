# Terraform S3 Bucket

## Project Overview

This project demonstrates how to create and configure an Amazon S3 bucket using Terraform (Infrastructure as Code).

The infrastructure is deployed on AWS in the `ap-south-1` (Mumbai) region.

## Technologies Used

- AWS S3
- Terraform
- AWS CLI
- HCL (HashiCorp Configuration Language)

## Features

- Creates an Amazon S3 bucket using Terraform.
- Enables S3 bucket versioning.
- Blocks public access to protect bucket contents.
- Uses tags to identify and manage AWS resources.

## Project Structure

```text
Terraform-S3-Bucket/
├── main.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Prerequisites

- AWS account
- AWS CLI installed and configured
- Terraform installed
- IAM permissions to create and configure S3 buckets

## Deployment Steps

**1. Initialize Terraform**

```bash
terraform init
```

**2. Validate the configuration**

```bash
terraform validate
```

**3. Review the execution plan**

```bash
terraform plan
```

**4. Create AWS resources**

```bash
terraform apply
```

Type `yes` when prompted.

## Resources Created

| AWS Resource | Purpose |
|---|---|
| S3 Bucket | Object storage |
| S3 Bucket Versioning | Keeps object versions |
| S3 Public Access Block | Prevents public access |

## Cleanup

To remove the resources created by this project:

```bash
terraform destroy
```

Review the plan carefully before confirming. This removes the infrastructure managed by this Terraform configuration.

## Learning Outcome

Through this project, I practiced Terraform fundamentals, AWS S3 resource provisioning, infrastructure configuration, versioning, and public access security.
## Project Screenshots

### 1. Terraform Deployment Success
![Terraform Apply Success](screenshots/terraform-apply-success.png)

### 2. S3 Bucket Versioning Enabled
![S3 Versioning Enabled](screenshots/s3-versioning-enabled.png)

### 3. S3 Block Public Access
![S3 Block Public Access](screenshots/s3-block-public-access.png)
