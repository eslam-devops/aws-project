output "cloudfront_domain_name" {
  value = module.cloudfront.cloudfront_domain_name
}

output "cloudwatch_alarms" {
  value = {
    ec2_cpu_alarms     = module.cloudwatch.ec2_cpu_alarms
    asg_cpu_alarm      = module.cloudwatch.asg_cpu_alarm
    alb_requests_alarm = module.cloudwatch.alb_requests_alarm
  }
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.network.vpc_id
}
output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = module.network.public_subnet_ids
}
output "alb_arn" {
  description = "The ARN of the ALB"
  value       = module.alb_asg.alb_arn
}
output "asg_name" {
  description = "The name of the Auto Scaling Group"
  value       = module.alb_asg.asg_name
}
output "ec2_instance_private_ips" {
  description = "The private IPs of the EC2 instances in the ASG"
  # Not available from the alb_asg module; remove this output or implement in module.
  value = null
}
# output "cloudfront_domain_name" {
#   value = module.cloudfront.cloudfront_domain_name
# }
output "cloudfront_distribution_id" {
  value = module.cloudfront.cloudfront_distribution_id
}
# output "ec2_instance_ids" {
#   value = module.alb_asg.instance_ids
# }
output "ec2_instance_ids" {
  description = "The IDs of the EC2 instances in the ASG"
  value       = module.alb_asg.instance_ids
}

# output "ec2_instance_private_ips" {
#   description = "The private IPs of the EC2 instances in the ASG"
#   value       = module.alb_asg.ec2_instance_private_ips
# }


# output "cloudwatch_alarms" {
#   value = {
#     ec2_cpu_alarms     = module.cloudwatch.ec2_cpu_alarms
#     asg_cpu_alarm      = module.cloudwatch.asg_cpu_alarm
#     alb_requests_alarm = module.cloudwatch.alb_requests_alarm
#   }
# }
# output "alb_dns_name" {
#   description = "The DNS name of the ALB"
#   value       = module.alb_asg.alb_dns_name
# }
# output "ec2_instance_ids" {
#   description = "The IDs of the EC2 instances in the ASG"
#   value       = module.alb_asg.ec2_instance_ids
# }
