provider "aws" {
    region = "us-east-1"
}

variable "ami" {
  description = "This is AMI for the instance"
  type        = string

  validation {
    condition     = length(var.ami) > 4 && substr(var.ami, 0, 4) == "ami-"
    error_message = "The ami variable must be a valid AMI ID starting with 'ami-'."
  }
}

variable "instance_type" {
  description = "This is the instance type, for example: t2.micro"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "The instance_type must be a valid EC2 instance type (e.g. t2.micro)."
  }
}

resource "aws_instance" "example" {
    ami = var.ami
    instance_type = var.instance_type
}