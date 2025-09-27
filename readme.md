# SoftDrinks Cost Optimizer — AWS Infra

This project demonstrates a production-style deployment of a microservice (Flask) with supporting infra:
- AWS ECS (Fargate)
- RDS (Postgres)
- EFS
- ALB
- Jenkins CI/CD
- Monitoring (Prometheus + Grafana)

## Setup Steps
1. Clone this repo
2. Deploy infra with Terraform (`terraform init && terraform apply`)
3. Build & push Docker image via Jenkins pipeline
4. Access app via ALB DNS output
5. (Optional) Run monitoring stack: `docker-compose up`

## Costs
- ECS Fargate (0.25 vCPU, 0.5 GB RAM) ~ $0.012/hr
- RDS t3.micro (free tier eligible) ~ $0 (first 12 months)
- Jenkins EC2 (t2.micro) ~ free tier eligible
- ALB ~ $0.0225/hr
- CloudWatch basic monitoring ~ free
- Prometheus & Grafana run locally (free)
