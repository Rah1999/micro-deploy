# Micro Deploy

## Overview

This project demonstrates a complete DevOps workflow for deploying a containerized Python web application on **AWS ECS Fargate** using **Terraform** and **GitHub Actions**.

The application is containerized using Docker, infrastructure is provisioned using Terraform, and the CI/CD pipeline automates Docker image validation, image build, Amazon ECR push, and ECS deployment.

---

# Project Structure

```
micro-deploy/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── security.tf
│   ├── ecs.tf
│   └── outputs.tf
│
├── Dockerfile
├── app.py
├── requirements.txt
├── .dockerignore
├── .gitignore
└── README.md
```

---

# Technologies Used

* Python
* Docker
* AWS ECS Fargate
* Amazon ECR
* Application Load Balancer (Existing)
* Amazon CloudWatch
* Terraform
* GitHub Actions

---

# Prerequisites

The following AWS resources are assumed to already exist:

* VPC
* Public and Private Subnets
* Internet Gateway
* NAT Gateway
* Application Load Balancer
* Target Group
* ALB Security Group

Terraform provisions:

* ECS Cluster
* ECS Service
* ECS Task Definition
* ECS Task Execution Role
* ECS Security Group
* CloudWatch Log Group

---

# Build Docker Image Locally

```bash
docker build -t microdeploy .
```

Run the container:

```bash
docker run -p 5000:5000 microdeploy
```

Verify the application:

```
http://localhost:5000
```

Expected response:

```json
{
  "message": "Micro Deploy Assignment",
  "status": "success",
  "version": "1.0"
}
```

---

# Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply
```

---

# CI/CD Pipeline

The GitHub Actions workflow performs the following steps automatically on every push to the `main` branch:

1. Checkout repository
2. Lint Dockerfile using Hadolint
3. Validate Terraform configuration
4. Build Docker image
5. Authenticate with AWS
6. Push Docker image to Amazon ECR
7. Execute Terraform Plan
8. Deploy infrastructure using Terraform Apply

---

# GitHub Repository Variables

The following GitHub Variables are required:

* PROJECT_NAME
* AWS_REGION
* VPC_ID
* PRIVATE_SUBNET_IDS
* ALB_SECURITY_GROUP_ID
* TARGET_GROUP_ARN
* IMAGE_URI

---

# GitHub Secrets

The following GitHub Secrets are required:

* AWS_ACCESS_KEY_ID
* AWS_SECRET_ACCESS_KEY

---

# Security Considerations

* No AWS credentials are hardcoded.
* Docker container runs as a non-root user.
* Sensitive values are stored using GitHub Secrets and Variables.
* ECS tasks run inside private subnets.
* Security Groups restrict inbound traffic to only the Application Load Balancer.

---

# Architecture

```
Developer
     │
     ▼
GitHub Repository
     │
     ▼
GitHub Actions
     │
     ├── Hadolint
     ├── Docker Build
     ├── Push Image to Amazon ECR
     └── Terraform Apply
              │
              ▼
AWS ECS Fargate
              │
              ▼
Application Load Balancer
              │
              ▼
Python Application
```

---

# Assumptions and Trade-offs

This project assumes that the VPC, subnets, NAT Gateway, Application Load Balancer, Target Group, and ALB Security Group already exist. Terraform provisions only the ECS resources required for application deployment.

The GitHub Actions workflow includes Amazon ECR image push and Terraform deployment to demonstrate a complete CI/CD pipeline. For simplicity, Terraform state is managed locally rather than using a remote backend such as Amazon S3 with DynamoDB locking.

---


