
variable  "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Instance type of EC2"

  validation {
    # Returns true if var.enviroinstance_typenment is one of the items in the list
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be one of t3.small, t3.micro, t3.medium or t3.large."
  }
}


variable  "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "AMI ID of the instance"
}

/* variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-locals"
        Environment = "dev"
        Terraform = "true"
        Project = "roboshop"
    }
} */

variable "project" {
    default = "roboshop"
}


variable "environment" {
    default = "dev"
}


variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number
    default = 0
}





#variables precedence order
#1. default --> t3.micro
#2. terraform.tfvars --> t3.small
#3. environment variable --> t3.medium
#4. command line variable --> t3.large
#========priority order of variables========
#1. command line ---terraform plan  -var="instance_type=t3.large"
#2. terraform.tfvars ----terraform plan
#3. environment variable
#4. default
#5. prompt

#----command to set environment variable---
#export TF_VAR_instance_type=t3.medium --for Linux and for Gitbash too
#set TF_VAR_instance_type=t3.medium --for Windows
#unset TF_VAR_instance_type --for Linux
#unset TF_VAR_instance_type --for Windows

#if you change the file name (variables.ts /terraform.tfvars) then you need to pass the file name in the command line using -var-file option
#terraform plan -var-file="dev.tfvars" 
#terraform apply -var-file="dev.tfvars"



