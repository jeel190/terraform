# AWS S3 Public Object Hosting with Terraform

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.5.0-7B42BC?style=flat-square&logo=terraform&logoColor=white)
![AWS S3](https://img.shields.io/badge/AWS-Amazon%20S3-FF9900?style=flat-square&logo=amazonaws&logoColor=white)
![Region](https://img.shields.io/badge/Region-ap--south--1%20(Mumbai)-232F3E?style=flat-square&logo=amazon-aws&logoColor=white)
![Student ID](https://img.shields.io/badge/Student%20ID-24UG00241-0A66C2?style=flat-square)

Automated provisioning of an **Amazon S3** bucket using **Terraform** to host and serve assignment documents over a public HTTPS URL.

---

## Architecture Overview

```text
+-------------------+       +---------------------------------------+
|                   |       |           AWS Cloud (ap-south-1)      |
|  Terraform CLI    | ----> |                                       |
|  (Local Machine)  |       |  +---------------------------------+  |
|                   |       |  | S3 Bucket:                      |  |
+-------------------+       |  | terraform-s3-24ug00241          |  |
                            |  |                                 |  |
                            |  | - Public Access Block: Disabled |  |
                            |  | - Bucket Policy: s3:GetObject   |  |
                            |  | - Object: 24UG00241-assignment  |  |
                            |  +---------------------------------+  |
                            +---------------------------------------+
                                                |
                                                v
                              Public HTTPS URL (Read-Only Access)
```

---

## AWS Resources Provisioned

| Resource | Terraform Type | Purpose |
| :--- | :--- | :--- |
| **S3 Bucket** | `aws_s3_bucket` | Creates the storage bucket `terraform-s3-24ug00241` in `ap-south-1` with assignment tags |
| **Public Access Block** | `aws_s3_bucket_public_access_block` | Unblocks public bucket policies at the bucket level so objects can be read publicly |
| **Bucket Policy** | `aws_s3_bucket_policy` | Grants `s3:GetObject` (`Allow`, `Principal: "*"`) on all objects inside the bucket |
| **S3 Object** | `aws_s3_object` | Uploads the assignment PDF as `24UG00241-assignment.pdf` with `application/pdf` MIME type |

---

## Project Details

| Parameter | Value |
| :--- | :--- |
| **Student ID** | `24UG00241` |
| **Cloud Provider** | Amazon Web Services (`hashicorp/aws ~> 6.0`) |
| **AWS Region** | `ap-south-1` (Asia Pacific – Mumbai) |
| **S3 Bucket Name** | `terraform-s3-24ug00241` |
| **Uploaded Object Key** | `24UG00241-assignment.pdf` |
| **Content Type** | `application/pdf` |

---

## Repository Structure

```text
Terraform_S3_24UG00241/
├── main.tf                # AWS provider, S3 bucket, public access block, policy & object upload
├── variables.tf           # Configurable region, student ID, and bucket name
├── outputs.tf             # Exposes bucket name, ARN, and public object URL
├── .terraform.lock.hcl    # Provider dependency lock file
├── .gitignore             # Excludes local .terraform/ cache and .tfstate files
└── README.md              # Project documentation
```

---

## How to Run

### Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.5.0`
- [AWS CLI](https://aws.amazon.com/cli/) configured with IAM credentials (`aws configure`) having S3 permissions

### Deployment Steps

```bash
# 1. Initialize the working directory and download the AWS provider
terraform init

# 2. Format and validate configuration files
terraform fmt
terraform validate

# 3. Preview the infrastructure changes
terraform plan

# 4. Provision the S3 bucket, policy, and upload the PDF
terraform apply
```

---

## Public Object URL

Once applied, the uploaded PDF is publicly accessible at:

- **PDF:** https://terraform-s3-24ug00241.s3.ap-south-1.amazonaws.com/24UG00241-assignment.pdf

---

## Cleanup

To remove all created AWS resources when they are no longer needed:

```bash
terraform destroy
```
