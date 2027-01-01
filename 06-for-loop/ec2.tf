resource "aws_instance" "medplus" {
  for_each = var.instances
  ami           = var.ami_id
  instance_type = each.value.instance_type
  vpc_security_group_ids = [
    aws_security_group.common.id,
    aws_security_group.medplus[each.key].id
    ]

    tags = {
        Name = "${var.project}-${var.environment}-${each.key}"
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
  for_each = var.instances
  name        = "${var.project}-${var.environment}-${each.key}"
  description = "A component SG for the instance of medplus"

  ingress {
    from_port       = each.value.port_no
    to_port         = each.value.port_no
    protocol        = "tcp" 
    cidr_blocks      = ["0.0.0.0/0"]
  }
  
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
}