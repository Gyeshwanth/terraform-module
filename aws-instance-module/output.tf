output "public_ip" {
  value = aws_instance.template_vm.public_ip
}

output "private_ip" {
  value = aws_instance.template_vm.private_ip
}
