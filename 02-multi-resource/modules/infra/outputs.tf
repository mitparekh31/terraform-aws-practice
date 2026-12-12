output "public_ip" {
  value = aws_instance.dynamic_instance.public_ip
}

output "key_name" {
  value = aws_instance.dynamic_instance.key_name
}

output "bucket_name" {
  value = aws_s3_bucket.s3_bucket.bucket
}

output "vpc_id" {
  value = data.aws_vpc.default.id
}
