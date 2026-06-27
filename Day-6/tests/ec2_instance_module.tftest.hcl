mock_provider "aws" {}

run "ec2_module_uses_correct_ami" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-053b0d53c279acc90"
    instance_type = "t2.micro"
  }

  assert {
    condition     = aws_instance.example.ami == "ami-053b0d53c279acc90"
    error_message = "EC2 instance AMI does not match the expected value"
  }
}

run "ec2_module_uses_correct_instance_type" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-053b0d53c279acc90"
    instance_type = "t2.micro"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t2.micro"
    error_message = "EC2 instance type should be t2.micro"
  }
}

run "ec2_module_with_custom_ami" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-0c55b159cbfafe1f0"
    instance_type = "t2.micro"
  }

  assert {
    condition     = aws_instance.example.ami == "ami-0c55b159cbfafe1f0"
    error_message = "EC2 instance should use the custom AMI provided"
  }
}

run "ec2_module_with_large_instance_type" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-053b0d53c279acc90"
    instance_type = "t2.xlarge"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t2.xlarge"
    error_message = "EC2 instance type should be overridable"
  }
}

run "ec2_module_with_medium_instance_type" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-053b0d53c279acc90"
    instance_type = "t2.medium"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t2.medium"
    error_message = "EC2 instance type should support t2.medium for staging"
  }
}

run "ec2_module_with_different_ami_and_type" {
  command = plan

  module {
    source = "./modules/ec2_instance"
  }

  variables {
    ami           = "ami-abc123def456"
    instance_type = "t3.large"
  }

  assert {
    condition     = aws_instance.example.ami == "ami-abc123def456"
    error_message = "EC2 instance should accept any valid AMI"
  }

  assert {
    condition     = aws_instance.example.instance_type == "t3.large"
    error_message = "EC2 instance should accept t3 instance types"
  }
}
