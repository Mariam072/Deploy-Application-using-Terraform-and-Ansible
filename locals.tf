locals {
  environment  = var.config.environment
  region       = var.config.region
  project_name = var.config.project_name
  owner        = var.config.owner

  instance_type  = var.config.instance_type_map[local.environment]
  instance_count = var.config.base_instance_count[local.environment]
  allowed_ports = concat([22], var.config.allowed_ports_map[local.environment])
  common_tags = {
    Project     = local.project_name
    Owner       = local.owner
    Environment = local.environment
    Terraform   = "true"
  }
}
