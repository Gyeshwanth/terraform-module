
module "ec2" {
  source = "../aws-instance-module/"

  instance_type = var.instance_type
  sg_ids = var.security_group_id
  instance_name = var.my_instance
  ami_id = var.ami_id

}