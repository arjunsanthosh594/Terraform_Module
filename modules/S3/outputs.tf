output "bucket_arn" {
  value = aws_s3_bucket.website3.arn
}

output "instance_profile_name" {
  value = aws_iam_instance_profile.ec2_profile.name
}
