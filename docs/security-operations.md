# Security and Operations Guide

## 1. Secrets and Credential Hygiene
- Never commit `.env`, `.env.local`, private keys, or real AWS credentials to Git; keep `.env.example` as a template only.
- Floci uses dummy local credentials (`test`/`test`) strictly for local emulation on `http://localhost:4566`; real AWS production must use IAM roles (IRSA/ECS task roles/instance profiles) and AWS Secrets Manager or Parameter Store.

## 2. Network, TLS, and Access Controls
- Local development binds ports (`8090`, `8080`, `4566`) for local testing; in real AWS (`infra/aws-prod/`), place compute in private subnets behind an HTTPS/TLS Application Load Balancer (ALB) with security groups restricting ingress to required ports.
- Enforce least-privilege IAM policies (for example, scoping S3 bucket permissions to the specific Virto media/asset buckets rather than `*`).

## 3. Backups, Monitoring, and Operations
- **Backups & Persistence:** Back up SQL Server (or Amazon RDS) regularly, protect persistent volumes against accidental `docker compose down -v`, and enable S3 versioning/lifecycle rules in production.
- **Monitoring & Logging:** Centralize container/application logs and metrics (CloudWatch Logs/Metrics/Alarms in AWS) and monitor healthchecks, container restarts, and API error rates.
