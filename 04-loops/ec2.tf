resource "aws_instance" "medplus" {
  count = length(var.instances)
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [
    aws_security_group.common.id,
    aws_security_group.medplus[count.index].id
    ]

    tags = {
        Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
}

resource "aws_security_group" "common" {
  name        = "${var.project}-${var.environment}-common"
  description = "COMMON SECURITY GROUP FOR ALL EC2 INSTANCES of MEDPLUS"

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-common"
  }
}

resource "aws_security_group" "medplus" {
  #count = 10
  count = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "A component SG for the instance of roboshop"

  ingress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}