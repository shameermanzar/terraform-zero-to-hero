module "networking" {
  source = "../../modules/networking"

  vpc_cidr           = var.cidr
  subnet_cidrs       = ["10.0.0.0/24", "10.0.1.0/24"]
  availability_zones = ["us-east-1a", "us-east-1b"]
  map_public_ip      = true
}

module "web_sg" {
  source = "../../modules/security-group"

  name   = "web"
  vpc_id = module.networking.vpc_id
}

resource "aws_s3_bucket" "example" {
  bucket = "abhisheksterraform2023project"
}

module "webserver1" {
  source = "../../modules/ec2-instance"

  ami                    = "ami-0261755bbcb8c4a84"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [module.web_sg.security_group_id]
  subnet_id              = module.networking.subnet_ids[0]
  user_data              = base64encode(file("userdata.sh"))

  tags = {
    Name = "webserver1"
  }
}

module "webserver2" {
  source = "../../modules/ec2-instance"

  ami                    = "ami-0261755bbcb8c4a84"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [module.web_sg.security_group_id]
  subnet_id              = module.networking.subnet_ids[1]
  user_data              = base64encode(file("userdata1.sh"))

  tags = {
    Name = "webserver2"
  }
}

resource "aws_lb" "myalb" {
  name               = "myalb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [module.web_sg.security_group_id]
  subnets         = module.networking.subnet_ids

  tags = {
    Name = "web"
  }
}

resource "aws_lb_target_group" "tg" {
  name     = "myTG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = module.networking.vpc_id

  health_check {
    path = "/"
    port = "traffic-port"
  }
}

resource "aws_lb_target_group_attachment" "attach1" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = module.webserver1.instance_id
  port             = 80
}

resource "aws_lb_target_group_attachment" "attach2" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = module.webserver2.instance_id
  port             = 80
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.myalb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.tg.arn
    type             = "forward"
  }
}

output "loadbalancerdns" {
  value = aws_lb.myalb.dns_name
}
