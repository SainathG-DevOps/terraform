resource "aws_instance" "conditions" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = var.environment == "dev" ? "t2.micro" : "t2.medium"
  vpc_security_group_ids = [aws_security_group.conditions.id]

    tags = {
        Name = "medplus-conditions"
    }
}

resource "aws_security_group" "conditions" {
  name        = "medplus-conditions"
  description = "Allow HTTP and SSH traffic"


  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "medplus-conditions"
  }
}