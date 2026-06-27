provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami                         = var.ami_value
  instance_type               = var.instance_type_value
  subnet_id                   = var.subnet_id_value
  associate_public_ip_address = true

  lifecycle {
    postcondition {
      condition     = self.public_ip != ""
      error_message = "The instance did not receive a public IP despite associate_public_ip_address = true."
    }
  }
}
