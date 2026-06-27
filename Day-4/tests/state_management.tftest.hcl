mock_provider "aws" {}

run "ec2_instance_uses_correct_ami" {
  command = plan

  assert {
    condition     = aws_instance.abhishek.ami == "ami-053b0d53c279acc90"
    error_message = "EC2 instance should use the correct AMI"
  }
}

run "ec2_instance_uses_correct_instance_type" {
  command = plan

  assert {
    condition     = aws_instance.abhishek.instance_type == "t2.micro"
    error_message = "EC2 instance should use t2.micro"
  }
}

run "ec2_instance_uses_correct_subnet" {
  command = plan

  assert {
    condition     = aws_instance.abhishek.subnet_id == "subnet-019ea91ed9b5252e7"
    error_message = "EC2 instance should use the correct subnet"
  }
}

run "s3_bucket_has_correct_name" {
  command = plan

  assert {
    condition     = aws_s3_bucket.s3_bucket.bucket == "abhishek-s3-demo-xyz"
    error_message = "S3 bucket should have the correct name"
  }
}

run "dynamodb_table_has_correct_name" {
  command = plan

  assert {
    condition     = aws_dynamodb_table.terraform_lock.name == "terraform-lock"
    error_message = "DynamoDB table should be named 'terraform-lock'"
  }
}

run "dynamodb_table_uses_pay_per_request" {
  command = plan

  assert {
    condition     = aws_dynamodb_table.terraform_lock.billing_mode == "PAY_PER_REQUEST"
    error_message = "DynamoDB table should use PAY_PER_REQUEST billing"
  }
}

run "dynamodb_table_has_correct_hash_key" {
  command = plan

  assert {
    condition     = aws_dynamodb_table.terraform_lock.hash_key == "LockID"
    error_message = "DynamoDB table should have LockID as hash key"
  }
}
