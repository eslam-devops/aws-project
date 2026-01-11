data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}
# data "aws_subnets" "supported" {
#   filter {
#     name   = "availability-zone"
#     values = ["us-east-1a", "us-east-1b", "us-east-1c", "us-east-1d", "us-east-1f"]
# #   }
#   filter {
#     name   = "default-for-az"
#     values = ["true"]
#   }
# }


resource "aws_instance" "this" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.security_group_ids
  key_name                    = var.key_pair_name
  associate_public_ip_address = true
  user_data                   = var.user_data


  tags = {
    Name = var.instance_name
  }
}
