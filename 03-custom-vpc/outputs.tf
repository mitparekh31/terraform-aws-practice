# outputs.tf (Root 03-custom-vpc Directory)

# ==================== GLOBAL NETWORK OUTPUTS ====================

output "custom_vpc_id" {
  description = "The core system ID of your custom VPC network"
  value       = module.vpc.instance_vpc_id
}

# ==================== ENVIRONMENT SPECIFIC OUTPUTS ====================

# --- DEVELOPMENT ---
output "dev_environment_details" {
  description = "Operational endpoints for the Development tier"
  value = {
    public_ip   = module.vpc.module_public_ip
    private_ip  = module.vpc.module_private_ip
    s3_bucket   = module.vpc.s3_bucket_name
  }
}
