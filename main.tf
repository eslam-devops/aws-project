module "iam" {
  source = "./modules/iam_custom"
  roles = {
    ec2_role = {
      service = "ec2"
      enabled = true
      policies = [
        "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
        "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
        "arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess",
        "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
        "arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess"

      ]
    }
  }
}

module "network" {
  source         = "./modules/network"
  name           = "app"
  vpc_cidr       = "10.0.0.0/16"
  azs            = ["us-east-1a", "us-east-1b"]
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  security_groups = {
    alb = {
      description = "ALB SG"
      ingress = [{
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        sg_refs     = []
      }]
      egress = [{
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        sg_refs     = []
      }]
    }
    ec2 = {
      description = "EC2 SG"
      ingress = [{
        from_port = 80
        to_port   = 80
        protocol  = "tcp"
        sg_refs   = ["alb"]
        }, {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        sg_refs     = []
      }]
      egress = [{
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        sg_refs     = []
      }]
    }
  }
}

module "alb_asg" {
  source                    = "./modules/alb_asg"
  name                      = "web-app"
  vpc_id                    = module.network.vpc_id
  public_subnet_ids         = module.network.public_subnet_ids
  alb_sg_id                 = module.network.security_group_ids["alb"]
  ec2_sg_id                 = module.network.security_group_ids["ec2"]
  iam_instance_profile_name = module.iam.instance_profiles["ec2_role"].name
  key_pair_name             = aws_key_pair.this.key_name
}
resource "aws_key_pair" "this" {
  key_name   = "my-key-pair"
  public_key = file("~/.ssh/eslam_main_key.pub")
}

# output "alb_dns_name" {
#   description = "The DNS name of the ALB"
#   value       = module.alb_asg.alb_dns_name
# }
# output "ec2_instance_ids" {
#   description = "The IDs of the EC2 instances in the ASG"
#   value       = module.alb_asg.ec2_instance_ids
# }
# output "vpc_id" {
#   description = "The ID of the VPC"
#   value       = module.network.vpc_id
# }
# output "public_subnet_ids" {
#   description = "The IDs of the public subnets"
#   value       = module.network.public_subnet_ids
# }

data "aws_instances" "asg_instances" {
  filter {
    name   = "tag:aws:autoscaling:groupName"
    values = [module.alb_asg.asg_name]
  }
}


# CloudWatch Module
module "cloudwatch" {
  source           = "./modules/cloudwatch"
  alb_arn          = module.alb_asg.alb_arn
  asg_name         = module.alb_asg.asg_name
  ec2_instance_ids = data.aws_instances.asg_instances.ids
}
output "alb_dns_name" {
  description = "The DNS name of the ALB"
  value       = module.alb_asg.alb_dns_name
}

# CloudFront Module
module "cloudfront" {
  source       = "./modules/cloudfront"
  alb_dns_name = module.alb_asg.alb_dns_name
  alb_zone_id  = module.alb_asg.alb_zone_id
  #   domain_name  = "example.com" # ممكن تغيره أو تشيله إذا ما عندكش دومين
  #   enable_ssl   = false
}



