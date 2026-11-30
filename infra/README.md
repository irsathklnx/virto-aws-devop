# Infrastructure: Floci Local Emulation vs. Real AWS

- **Local Docker + Floci (`infra/floci/`):** Emulates AWS S3 on `http://localhost:4566` using local test credentials and `skip_*` provider flags for local Terraform/CLI testing. This does not mean Virto Commerce itself is running on real AWS.
- **Emulation Limitations:** Local emulation does not replicate real AWS multi-AZ SLAs, full IAM policy/STS enforcement, managed RDS/ElastiCache/OpenSearch operations, or production TLS/WAF/network boundaries.
- **Target Real AWS Architecture (`infra/aws-prod/`):** Multi-AZ VPC with public/private subnets, ECS (Fargate or EC2) behind an ALB with TLS/HTTPS, managed RDS / ElastiCache / S3, least-privilege IAM roles, Secrets Manager, and CloudWatch monitoring/alerts.
