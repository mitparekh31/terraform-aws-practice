output "development_url" {
  value = "http://${module.development-env-resources.alb_dns}"
}

output "production_url" {
  value = "http://${module.production-env-resources.alb_dns}"
}

output "development_vpc_id" {
  value = module.development-env-resources.vpc_id
}

output "production_vpc_id" {
  value = module.production-env-resources.vpc_id
}