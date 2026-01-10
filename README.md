# play-with-terraform

Terraform demo: ALB + ASG + CloudFront + CloudWatch modules.

Setup

1. Configure AWS credentials (environment variables or profile).
2. Initialize and plan:

```bash
terraform init
terraform plan
```

Notes

- I fixed module/output issues so `terraform plan` runs without unsupported-attribute errors.
- If you want EC2 private IPs exported, request it and I'll add a safe data lookup.

بالعربي

هذا المشروع يحتوي على وحدات Terraform لإنشاء ALB و ASG و CloudFront و CloudWatch. لتشغيله استخدم `terraform init` ثم `terraform plan`.
