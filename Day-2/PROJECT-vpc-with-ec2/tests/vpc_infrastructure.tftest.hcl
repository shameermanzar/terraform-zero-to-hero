mock_provider "aws" {}

variables {
  cidr = "10.0.0.0/16"
}

run "vpc_uses_correct_cidr_block" {
  command = plan

  assert {
    condition     = aws_vpc.myvpc.cidr_block == "10.0.0.0/16"
    error_message = "VPC CIDR block should be 10.0.0.0/16"
  }
}

run "vpc_with_custom_cidr" {
  command = plan

  variables {
    cidr = "172.16.0.0/16"
  }

  assert {
    condition     = aws_vpc.myvpc.cidr_block == "172.16.0.0/16"
    error_message = "VPC CIDR block should be overridable via variable"
  }
}

run "subnet1_uses_correct_cidr" {
  command = plan

  assert {
    condition     = aws_subnet.sub1.cidr_block == "10.0.0.0/24"
    error_message = "Subnet 1 should use CIDR 10.0.0.0/24"
  }
}

run "subnet1_is_in_correct_az" {
  command = plan

  assert {
    condition     = aws_subnet.sub1.availability_zone == "us-east-1a"
    error_message = "Subnet 1 should be in us-east-1a"
  }
}

run "subnet1_has_public_ip_mapping" {
  command = plan

  assert {
    condition     = aws_subnet.sub1.map_public_ip_on_launch == true
    error_message = "Subnet 1 should map public IP on launch"
  }
}

run "subnet2_uses_correct_cidr" {
  command = plan

  assert {
    condition     = aws_subnet.sub2.cidr_block == "10.0.1.0/24"
    error_message = "Subnet 2 should use CIDR 10.0.1.0/24"
  }
}

run "subnet2_is_in_correct_az" {
  command = plan

  assert {
    condition     = aws_subnet.sub2.availability_zone == "us-east-1b"
    error_message = "Subnet 2 should be in us-east-1b"
  }
}

run "subnet2_has_public_ip_mapping" {
  command = plan

  assert {
    condition     = aws_subnet.sub2.map_public_ip_on_launch == true
    error_message = "Subnet 2 should map public IP on launch"
  }
}

run "security_group_has_correct_name" {
  command = plan

  assert {
    condition     = aws_security_group.webSg.name == "web"
    error_message = "Security group should be named 'web'"
  }
}

run "security_group_has_correct_tags" {
  command = plan

  assert {
    condition     = aws_security_group.webSg.tags["Name"] == "Web-sg"
    error_message = "Security group should have tag Name = Web-sg"
  }
}

run "webserver1_uses_correct_instance_type" {
  command = plan

  assert {
    condition     = aws_instance.webserver1.instance_type == "t2.micro"
    error_message = "Webserver 1 should use t2.micro instance type"
  }
}

run "webserver2_uses_correct_instance_type" {
  command = plan

  assert {
    condition     = aws_instance.webserver2.instance_type == "t2.micro"
    error_message = "Webserver 2 should use t2.micro instance type"
  }
}

run "webserver1_uses_correct_ami" {
  command = plan

  assert {
    condition     = aws_instance.webserver1.ami == "ami-0261755bbcb8c4a84"
    error_message = "Webserver 1 should use the correct AMI"
  }
}

run "webserver2_uses_correct_ami" {
  command = plan

  assert {
    condition     = aws_instance.webserver2.ami == "ami-0261755bbcb8c4a84"
    error_message = "Webserver 2 should use the correct AMI"
  }
}

run "alb_is_external_facing" {
  command = plan

  assert {
    condition     = aws_lb.myalb.internal == false
    error_message = "ALB should be external-facing (not internal)"
  }
}

run "alb_is_application_type" {
  command = plan

  assert {
    condition     = aws_lb.myalb.load_balancer_type == "application"
    error_message = "ALB should be of type 'application'"
  }
}

run "alb_has_correct_name" {
  command = plan

  assert {
    condition     = aws_lb.myalb.name == "myalb"
    error_message = "ALB should be named 'myalb'"
  }
}

run "target_group_uses_http" {
  command = plan

  assert {
    condition     = aws_lb_target_group.tg.protocol == "HTTP"
    error_message = "Target group should use HTTP protocol"
  }

  assert {
    condition     = aws_lb_target_group.tg.port == 80
    error_message = "Target group should use port 80"
  }
}

run "target_group_has_correct_name" {
  command = plan

  assert {
    condition     = aws_lb_target_group.tg.name == "myTG"
    error_message = "Target group should be named 'myTG'"
  }
}

run "listener_uses_port_80" {
  command = plan

  assert {
    condition     = aws_lb_listener.listener.port == 80
    error_message = "ALB listener should use port 80"
  }

  assert {
    condition     = aws_lb_listener.listener.protocol == "HTTP"
    error_message = "ALB listener should use HTTP protocol"
  }
}

run "s3_bucket_has_correct_name" {
  command = plan

  assert {
    condition     = aws_s3_bucket.example.bucket == "abhisheksterraform2023project"
    error_message = "S3 bucket should have the correct name"
  }
}

run "target_group_attachment_uses_port_80" {
  command = plan

  assert {
    condition     = aws_lb_target_group_attachment.attach1.port == 80
    error_message = "Target group attachment 1 should use port 80"
  }

  assert {
    condition     = aws_lb_target_group_attachment.attach2.port == 80
    error_message = "Target group attachment 2 should use port 80"
  }
}
