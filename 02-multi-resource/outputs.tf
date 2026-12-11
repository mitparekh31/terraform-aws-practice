# ==================== DEV OUTPUTS ====================
output "dev_public_ip" {
  value = module.dev-build.public_ip
}

output "dev_s3_bucket_name" {
  value = module.dev-build.bucket_name
}

# ==================== STAGING OUTPUTS ====================
output "staging_public_ip" {
  value = module.staging-build.public_ip
}

output "staging_s3_bucket_name" {
  value = module.staging-build.bucket_name
}

# ==================== PROD OUTPUTS ====================
output "prod_public_ip" {
  value = module.prod-build.public_ip
}

output "prod_s3_bucket_name" {
  value = module.prod-build.bucket_name
}
