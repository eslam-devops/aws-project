# Use Default VPC automatically
data "aws_vpc" "default" {
  default = true
}

# Get default subnets
data "aws_subnets" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

data "aws_subnets" "supported" {
  filter {
    name   = "availability-zone"
    values = ["us-east-1a", "us-east-1b", "us-east-1c", "us-east-1d", "us-east-1f"]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}


# Create Key Pair from your public key
# resource "aws_key_pair" "this" {
#   key_name   = "eslam_main_key"
#   public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDfnNQ4kPW4kRelzIh8EtfAqPxgczDb7Njs3+z5FZBri eslam@zain.com"
# }

module "network" {
  source = "./modules/network"
  vpc_id = data.aws_vpc.default.id
}

module "ec2" {
  source = "./modules/ec2"

  instance_name      = "eslam-ec2"
  subnet_id          = data.aws_subnets.supported.ids[0]
  security_group_ids = [module.network.security_group_id]
  key_pair_name      = "eslam_main_key"

  user_data = file("${path.module}/user-data.sh")
}
