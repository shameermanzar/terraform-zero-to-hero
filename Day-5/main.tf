# Define the AWS provider configuration.
provider "aws" {
  region = "us-east-1" # Replace with your desired AWS region.
}

variable "cidr" {
  default = "10.0.0.0/16"
}

resource "aws_key_pair" "example" {
  key_name   = "terraform-demo-abhi"     # Replace with your desired key name
  public_key = file("~/.ssh/id_rsa.pub") # Replace with the path to your public key file
}

module "networking" {
  source = "../modules/networking"

  vpc_cidr           = var.cidr
  subnet_cidrs       = ["10.0.0.0/24"]
  availability_zones = ["us-east-1a"]
  map_public_ip      = true
}

module "web_sg" {
  source = "../modules/security-group"

  name   = "web"
  vpc_id = module.networking.vpc_id
}

module "server" {
  source = "../modules/ec2-instance"

  ami                    = "ami-0261755bbcb8c4a84"
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.example.key_name
  vpc_security_group_ids = [module.web_sg.security_group_id]
  subnet_id              = module.networking.subnet_ids[0]

  tags = {
    Name = "web-server"
  }
}

# Note: Provisioners (file + remote-exec) should be used directly on
# aws_instance resources when needed. The shared ec2-instance module
# covers the common instance configuration; add provisioner blocks in
# a separate resource or use a null_resource if provisioning is required.
resource "null_resource" "provisioner" {
  depends_on = [module.server]

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("~/.ssh/id_rsa")
    host        = module.server.public_ip
  }

  provisioner "file" {
    source      = "app.py"
    destination = "/home/ubuntu/app.py"
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Hello from the remote instance'",
      "sudo apt update -y",
      "sudo apt-get install -y python3-pip",
      "cd /home/ubuntu",
      "sudo pip3 install flask",
      "sudo python3 app.py &",
    ]
  }
}
