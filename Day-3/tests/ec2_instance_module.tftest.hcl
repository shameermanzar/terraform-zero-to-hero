mock_provider "aws" {}

variables {
  ami_value           = "ami-053b0d53c279acc90"
  instance_type_value = "t2.micro"
  subnet_id_value     = "subnet-019ea91ed9b5252e7"
}

run "ec2_instance_uses_correct_ami" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.ami == "ami-053b0d53c279acc90"
    error_message = "EC2 instance AMI does not match the expected value"
  }
}

run "ec2_instance_uses_correct_instance_type" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t2.micro"
    error_message = "EC2 instance type does not match the expected value"
  }
}

run "ec2_instance_uses_correct_subnet" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.subnet_id == "subnet-019ea91ed9b5252e7"
    error_message = "EC2 instance subnet_id does not match the expected value"
  }
}

run "ec2_instance_has_public_ip_enabled" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.associate_public_ip_address == true
    error_message = "EC2 instance should have public IP association enabled"
  }
}

run "ec2_instance_with_different_instance_type" {
  command = plan

  variables {
    ami_value           = "ami-053b0d53c279acc90"
    instance_type_value = "t2.large"
    subnet_id_value     = "subnet-019ea91ed9b5252e7"
  }

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t2.large"
    error_message = "EC2 instance type should be overridable via variable"
  }
}

run "ec2_instance_with_different_ami" {
  command = plan

  variables {
    ami_value           = "ami-0c55b159cbfafe1f0"
    instance_type_value = "t2.micro"
    subnet_id_value     = "subnet-abcdef123456"
  }

  module {
    source = "./modules/ec2_instance"
  }

  assert {
    condition     = aws_instance.example.ami == "ami-0c55b159cbfafe1f0"
    error_message = "EC2 instance AMI should be overridable via variable"
  }

  assert {
    condition     = aws_instance.example.subnet_id == "subnet-abcdef123456"
    error_message = "EC2 instance subnet should be overridable via variable"
  }
}
