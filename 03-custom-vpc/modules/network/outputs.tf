output "s3_bucket_name" {
  description = "The globally unique name of the S3 bucket"
  value       = aws_s3_bucket.s3_bucket.bucket
}

output "instance_vpc_id" {
  value       = aws_vpc.main.id
}

# ADD THESE TWO MISSING BLOCKS RIGHT HERE:
output "module_public_ip" {
  value       = aws_instance.web.public_ip
}

output "module_private_ip" {
  value       = aws_instance.web.private_ip
}
