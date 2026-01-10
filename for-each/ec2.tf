resource "aws_instance" "this" {
  for_each=var.instances  #terraform will create multiple instances based on the map provided in variable
  ami                    = "ami-09c813fb71547fc4f"
  instance_type          = each.value  #each.value will give the value of the current iteration
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  tags = {
    Name    = each.key  #each.key will give the key of the current iteration
    Purpose = "terraform-practice"
  }
}
resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_tls"
  }

}

output "ec_info" {

  value = aws_instance.this
}