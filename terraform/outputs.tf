output "s3_bucket" {
  value = aws_s3_bucket.vulnerable_bucket.bucket
}

output "lab_user" {
  value = aws_iam_user.low_priv_user.name
}

output "localstack_endpoint" {
  value = "http://localhost:4566"
}
