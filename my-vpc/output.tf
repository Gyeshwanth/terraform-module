# output "az-info" {
#   value = module.vpc.azs_info
# }

output "vpc_ip" {
  value = module.vpc.vpc_ip
}

output "public_subnets" {
  value = module.vpc.public_subnet_ids
}

output "private_subnets" {
  value = module.vpc.private_subnet_ids
}

output "database_subnets" {
  value = module.vpc.database_subnet_ids
}