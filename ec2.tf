resource "aws_instance" "my_nginix_server" {
  ami = "ami-0e12ffc2dd465f6e4"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  associate_public_ip_address = true
  user_data = <<-EOF
              #!/bin/bash
              sudo yum install nginx -y
              sudo systemctl start nginx
              EOF
  tags = {
    Name = "my_nginix_server"
  }
}