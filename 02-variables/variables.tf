variable "ami-id" {
  type = string
  default = "ami-0055977a6e828a4f4"
  description = "The AMI ID to use for the EC2 instance"
}

variable "instance-type" {
  type = string
  default = "t2.micro"
  description = "The instance type to use for the EC2 instance"
}

variable "ec2_tags" {
  type = map
  default = {
    Name = "mongodb"
    Environment = "production"
    Terraform = "true"
    project = "medplus"
    component = "mongodb"
  }
  description = "Tags to apply to the EC2 instance"
}

variable "cidr-blocks" {
  type = list
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type = number
  default = 0
}

variable "to_port" {
  type = number
  default = 0
}