output "bucket_id" {
  value = aws_s3_bucket.terraform_state.bucket
}

output "aws_s3_bucket_arn" {
  value = aws_s3_bucket.terraform_state.arn
}