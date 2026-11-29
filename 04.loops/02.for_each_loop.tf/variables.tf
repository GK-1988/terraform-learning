variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"

}


variable "ami_id" {
  type        = string
  description = "ami id for the EC2 instance"
  default     = "ami-0055977a6e828a4f4"
}

variable "instances" {
  type = map(any)
  default = {
    mongodb = {
      instance_type = "t3.micro"
      port_no       = 27017
    },
    redis = {
      instance_type = "t3.micro"
      port_no       = 6379
    },
    mysql = {
      instance_type = "t3.micro"
      port_no       = 3306
    },
    rabbitmq = {
      instance_type = "t3.micro"
      port_no       = 5672
    },
    catalogue = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    user = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    cart = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    shipping = {
      instance_type = "t3.micro"
      port_no       = 8080
    },

    payment = {
      instance_type = "t3.micro"
      port_no       = 8080
    },

    frontend = {
      instance_type = "t3.micro"
      port_no       = 80
    }
  }

}

variable "zone_id" {
  type    = string
  default = "Z0977219186C15T2CZIRP"
}

variable "domain_name" {
  default = "opsify.online"
}


# count = 10
#special variable count.index[]
#1st iteration count.index[0]--mongodb
#2nd iteration count.index[1]--redis