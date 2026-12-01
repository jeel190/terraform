variable "aws_region" {
  description = "AWS region where the S3 bucket will be created"
  type        = string
  default     = "ap-south-1"
}

variable "student_id" {
  description = "Student ID used in the assignment"
  type        = string
  default     = "24UG00241"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = "terraform-s3-24ug00241"
}
