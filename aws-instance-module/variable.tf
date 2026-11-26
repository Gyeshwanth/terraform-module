variable "instance_type" {
type = string

  validation {
    condition     = contains(["t3.micro","t3.small","t3.medium"],var.instance_type)
    error_message = "support type only t3.micro,t3.small,t3.medium"
  }
}
variable "ami_id" {
  type = string
  default = "ami-09c813fb71547fc4f"
  description = "AMI ID of the EC2 instance"
}

variable "sg_ids" {
  type=list
}
variable "instance_name" {
  type = map
  default = {
    "Name" = "instance_module"
  }
}