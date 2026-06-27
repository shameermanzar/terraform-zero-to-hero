variable "ami_value" {
  description = "value for the ami"
  type        = string

  validation {
    condition     = length(var.ami_value) > 4 && substr(var.ami_value, 0, 4) == "ami-"
    error_message = "The ami_value must be a valid AMI ID starting with 'ami-'."
  }
}

variable "instance_type_value" {
  description = "value for instance_type"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]*\\.[a-z0-9]+$", var.instance_type_value))
    error_message = "The instance_type_value must be a valid EC2 instance type (e.g. t2.micro)."
  }
}

variable "subnet_id_value" {
  description = "value for the subnet_id"
  type        = string

  validation {
    condition     = length(var.subnet_id_value) > 7 && substr(var.subnet_id_value, 0, 7) == "subnet-"
    error_message = "The subnet_id_value must be a valid subnet ID starting with 'subnet-'."
  }
}