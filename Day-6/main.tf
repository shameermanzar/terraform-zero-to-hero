provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "AMI ID for the EC2 instance"
  type        = string

  validation {
    condition     = length(var.ami) > 4 && substr(var.ami, 0, 4) == "ami-"
    error_message = "The ami variable must be a valid AMI ID starting with 'ami-'."
  }
}

variable "instance_type" {
  description = "Map of workspace names to EC2 instance types"
  type        = map(string)

  default = {
    "dev"   = "t2.micro"
    "stage" = "t2.medium"
    "prod"  = "t2.xlarge"
  }

  validation {
    condition     = length(var.instance_type) > 0
    error_message = "The instance_type map must contain at least one entry."
  }
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace, "t2.micro")
}