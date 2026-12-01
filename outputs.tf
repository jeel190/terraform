output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.assignment_bucket.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.assignment_bucket.arn
}

output "pdf_url" {
  description = "Public URL of the uploaded PDF"
  value       = "https://${aws_s3_bucket.assignment_bucket.bucket}.s3.${var.aws_region}.amazonaws.com/${aws_s3_object.assignment_pdf.key}"
}
