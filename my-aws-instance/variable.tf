variable "instance_type" {
  default = "t3.micro"
}

variable "security_group_id" {
  default = ["sg-0e2073a716fbb9bf0"]
}

variable "my_instance" {
  default = {
    "Name" ="mongodb"
    "terraform"="true"
    Environment = "dev"
  }
}

variable "ami_id" {
  default = "ami-0055977a6e828a4f4"
}