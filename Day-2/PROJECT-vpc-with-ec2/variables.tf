variable "cidr" {
  default = "10.0.0.0/16"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into instances. Avoid 0.0.0.0/0 in production."
  default     = "0.0.0.0/0"  # CHANGE THIS to your IP range (e.g., "203.0.113.0/24")
}