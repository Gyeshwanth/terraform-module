locals {
  common_tags= {
    terraform=true
    project= var.project
    environment=var.environment
  }
  az_name=slice(data.aws_availability_zones.available.names,0,2)
}