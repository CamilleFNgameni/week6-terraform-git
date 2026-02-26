output "My_private-ip" {
  value = aws_lightsail_instance.example.private_ip_address

}

output "my-public-ip" {
  value = aws_lightsail_instance.example.public_ip_address

}

