terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  required_version = ">= 1.5.0"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "assignment_bucket" {
  bucket = var.bucket_name

  tags = {
    Name       = "Terraform S3 Bucket - ${var.student_id}"
    Student_ID = var.student_id
    Assignment = "Cloud Computing"
  }
}

resource "aws_s3_bucket_public_access_block" "assignment_bucket" {
  bucket = aws_s3_bucket.assignment_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.assignment_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadForAssignmentObjects"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.assignment_bucket.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.assignment_bucket]
}

resource "aws_s3_object" "assignment_pdf" {
  bucket       = aws_s3_bucket.assignment_bucket.id
  key          = "24UG00241-assignment.pdf"
  source       = "${path.module}/Files/Images.pdf"
  etag         = filemd5("${path.module}/Files/Images.pdf")
  content_type = "application/pdf"

  depends_on = [aws_s3_bucket_policy.public_read]
}
