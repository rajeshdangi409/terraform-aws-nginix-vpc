output "ec2_public_ip" {
  description = "Public_ip of my_nginix_server"
  value = aws_instance.my_nginix_server.public_ip
}

output "ec2_url" {
  description = "Url_of_my_nginix_server"
  value = "http://${aws_instance.my_nginix_server.public_ip}"
}