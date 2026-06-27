variable "cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.cidr, 0))
    error_message = "The cidr variable must be a valid CIDR block (e.g. 10.0.0.0/16)."
  }
}