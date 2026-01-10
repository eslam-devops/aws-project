# AWS Terraform Infrastructure as Code Project

A comprehensive, production-ready Terraform project for deploying a scalable AWS infrastructure with load balancing, auto-scaling, content delivery, monitoring, and security best practices.

## 🎯 Project Overview

This repository contains a modular Terraform implementation that demonstrates enterprise-grade infrastructure design. The project showcases best practices in Infrastructure as Code (IaC), module composition, and AWS resource management.

**Key Features:**
- Fully modular Terraform architecture
- Application Load Balancer (ALB) with health checks
- Auto Scaling Group (ASG) for dynamic capacity management
- CloudFront CDN distribution for global content delivery
- Comprehensive CloudWatch monitoring and alarms
- Custom IAM policies and roles
- VPC with multi-tier networking
- EC2 instance provisioning and management

## 🏗️ Architecture

The infrastructure is organized into reusable modules:

```
├── modules/
│   ├── network/           # VPC, Subnets, Security Groups, Route Tables
│   ├── ec2_instance/      # EC2 instance configurations and templates
│   ├── alb_asg/           # Application Load Balancer and Auto Scaling Group
│   ├── cloudfront/        # CloudFront distribution and caching policies
│   ├── cloudwatch/        # Monitoring, alarms, and log groups
│   └── iam_custom/        # Custom IAM roles and policies
├── main.tf                # Root module composition
├── outputs.tf             # Output values for cross-stack references
└── .terraform.lock.hcl    # Provider lock file for reproducible deployments
```

### Architecture Flow

```
Internet → CloudFront (CDN) → ALB → Auto Scaling Group → EC2 Instances
                    ↓
            CloudWatch Monitoring & Alarms
```

## 📋 Prerequisites

Before deploying this infrastructure, ensure you have:

1. **AWS Account** - With appropriate IAM permissions
2. **Terraform** - v1.0+ ([terraform.io](https://www.terraform.io/downloads))
3. **AWS CLI** - v2.x for credential management
4. **Git** - For version control
5. **SSH Key Pair** - For EC2 instance access

### AWS Credentials Setup

**Method 1: AWS CLI**
```bash
aws configure
```

**Method 2: Environment Variables**
```bash
export AWS_ACCESS_KEY_ID="your_access_key"
export AWS_SECRET_ACCESS_KEY="your_secret_key"
export AWS_REGION="us-east-1"
```

**Method 3: Named Profile**
```bash
export AWS_PROFILE=your-profile-name
```

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/eslam-devops/aws-project.git
cd aws-project
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Plan Deployment

```bash
terraform plan -out=tfplan
```

### 5. Apply Configuration

```bash
terraform apply tfplan
```

### 6. Access Outputs

```bash
terraform output
```

Key outputs:
- ALB DNS name
- CloudFront domain name
- EC2 security group ID
- Auto Scaling Group name

## 📚 Module Documentation

### Network Module (`modules/network/`)

Manages VPC networking infrastructure:
- VPC with configurable CIDR blocks
- Public and private subnets across multiple AZs
- Internet Gateway and NAT Gateway
- Route tables and security groups

### EC2 Instance Module (`modules/ec2_instance/`)

Configures EC2 instances:
- AMI selection (Ubuntu or Amazon Linux)
- Instance type configuration
- User data script for bootstrap
- EBS volume management
- Resource tagging

### ALB & ASG Module (`modules/alb_asg/`)

Implements load balancing and auto-scaling:
- Application Load Balancer with health checks
- Auto Scaling Group with scaling policies
- Launch template configuration
- Scaling rules based on CPU utilization

### CloudFront Module (`modules/cloudfront/`)

Provides global content delivery:
- CloudFront distribution setup
- Origin configuration (ALB)
- Caching behaviors and TTLs
- Compression policies

### CloudWatch Module (`modules/cloudwatch/`)

Implements comprehensive monitoring:
- Log groups for application logs
- CloudWatch alarms
- Custom metrics
- SNS notification topics

### IAM Custom Module (`modules/iam_custom/`)

Manages security and access:
- Custom IAM roles for EC2
- Inline and managed policies
- Trust relationships
- Instance profiles

## 🔧 Configuration

### Main Variables

```hcl
variable "aws_region" {
  default = "us-east-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "desired_capacity" {
  default = 2
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
```

### Using terraform.tfvars

Create `terraform.tfvars` to override defaults:

```hcl
aws_region      = "eu-west-1"
instance_type   = "t3.small"
desired_capacity = 3
vpc_cidr        = "10.0.0.0/16"
```

**⚠️ Security Note:** Never commit `terraform.tfvars` with sensitive data to version control.

## 📊 Monitoring and Logs

### CloudWatch Dashboards

1. AWS Console → CloudWatch → Dashboards
2. Select the dashboard created by this project
3. Monitor key metrics in real-time

### Important Metrics

**ALB Metrics:**
- Target Response Time
- Request Count
- HTTP 4XX/5XX Error Count
- Healthy/Unhealthy Host Count

**ASG Metrics:**
- GroupDesiredCapacity
- GroupInServiceInstances
- GroupPendingInstances

**EC2 Metrics:**
- CPU Utilization
- Network In/Out
- Disk Operations

### Access Logs

```bash
aws logs tail /aws/ec2/application --follow
```

## 🔐 Security Best Practices

- **Security Groups** - Restrictive ingress rules
- **IAM Roles** - Principle of least privilege
- **Health Checks** - Auto-remediation
- **Encryption in Transit** - ALB HTTPS support
- **VPC Isolation** - Private subnets for compute
- **CloudFront** - DDoS protection via AWS Shield

### Recommendations

- [ ] Enable AWS WAF on CloudFront
- [ ] Implement VPC Flow Logs
- [ ] Enable CloudTrail for API auditing
- [ ] Use AWS Secrets Manager for sensitive data
- [ ] Regular security assessments

## 🛠️ Troubleshooting

### Common Issues

**Security group does not exist:**
```bash
terraform apply -target=module.network
```

**Insufficient capacity in AZ:**
Change availability zones or reduce instance count.

**ALB target unhealthy:**
```bash
aws ssm start-session --target <instance-id>
curl http://localhost:80/health
```

### Debugging

```bash
TF_LOG=DEBUG terraform apply
aws ec2 describe-instances --filters "Name=instance-state-name,Values=running"
aws elbv2 describe-target-health --target-group-arn <arn>
```

## 🗑️ Cleanup

```bash
terraform destroy
```

**⚠️ Important:** This will delete all resources including VPC, EC2 instances, ALB, CloudFront, and CloudWatch.

## 📈 Scaling Considerations

### Horizontal Scaling

```hcl
desired_capacity = 5  # Increase instances
```

### Vertical Scaling

```hcl
instance_type = "t3.small"  # Upgrade instance type
```

### Database Integration

1. Create `modules/rds/`
2. Add security group rules
3. Update IAM policies
4. Pass endpoint to application

## 🔄 CI/CD Integration

### GitHub Actions

Create `.github/workflows/terraform.yml`:

```yaml
name: Terraform CI/CD

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  terraform:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: hashicorp/setup-terraform@v2
      - run: terraform init
      - run: terraform plan
      - run: terraform apply -auto-approve
```

## 📝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Validate with `terraform validate`
5. Format with `terraform fmt`
6. Submit a pull request

## 📖 Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Terraform Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices)
- [AWS Architecture Center](https://aws.amazon.com/architecture/)

## 📄 License

This project is licensed under the **MIT License** - see [LICENSE](LICENSE) file for details.

## 👤 Author

**Eslam Zain**
- GitHub: [@eslam-devops](https://github.com/eslam-devops)
- LinkedIn: [Connect](https://linkedin.com/in/eslam-zain)

## 🙏 Acknowledgments

- AWS Terraform Provider community
- Terraform best practices
- Open-source DevOps community

---

**Last Updated:** January 2026

For issues, questions, or suggestions, please open an issue on GitHub.
