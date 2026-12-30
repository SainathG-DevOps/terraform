resource "aws_instance" "mongodb" {
  ami           = var.ami-id
  instance_type = var.instance-type
  vpc_security_group_ids = [aws_security_group.mongodb.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "mongodb" {
  name        = "mongodb"
  description = "Allow HTTP and SSH traffic"


  ingress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = var.cidr-blocks
  }

  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr-blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "medplus-mongodb"
  }
}