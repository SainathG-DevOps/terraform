output "instances_info" {
  value = aws_instance.medplus[0].private_ip
}