variable "ingress_rules" {
  default = {
    ssh = {
      port = 22
      cidr_blocks = ["0.0.0.0/0"]
      description = "opening ssh port 22 for all"
  }

  mysql = {
      port = 3306
      cidr_blocks = ["0.0.0.0/0"]
      description = "opening mysql port 3306 for all"
  }

  http = {
      port = 8080
      cidr_blocks = ["0.0.0.0/0"]
      description = "opening http port 8080 for all"
  }
  tcp = {
      port = 8081
      cidr_blocks = ["0.0.0.0/0"]
      description = "opening tcp port 8081 for all"
    }
  }
}