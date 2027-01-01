resource "aws_instance" "functions" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.functions.id]

  tags = merge(
    var.common_tag,
    {
      Name = "medplus-functions"
    }
  )
}

resource "aws_security_group" "functions" {
  name        = "medplus-functions"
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

  tags = merge(
    var.common_tag,
    {
    Name = "medplus-sg-functions"
    component = "poc"
    }
  )
}