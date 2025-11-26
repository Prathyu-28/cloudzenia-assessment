AWS Microservice Deployment using Terraform, ECS Fargate, ALB, and ECR
Overview

This project demonstrates deploying a simple Node.js microservice to AWS using:

Docker for containerization

Amazon ECR for image storage

Amazon ECS Fargate for serverless container hosting

Application Load Balancer (ALB) for traffic routing

Terraform for Infrastructure as Code (IaC)

The microservice exposes an HTTP endpoint that returns:
Hello from Microservice

The full infrastructure is automated using Terraform.

Architecture Diagram
User → ALB → Target Group → ECS Fargate Task → Docker Container → Node.js App

Repository Structure
aws-assessment/
│
├── microservice/
│ ├── Dockerfile
│ ├── index.js
│ ├── package.json
│
└── infrastructure/
├── main.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── terraform.lock.hcl

1. Microservice Setup

A simple Node.js service:

const express = require("express");
const app = express();
app.get('/', (req, res) => res.send("Hello from Microservice"));
app.listen(3000, () => console.log("Microservice running on port 3000"));

Build Docker image
docker build -t microservice:local .
docker run --rm -p 3000:3000 microservice:local

2. Push Image to Amazon ECR

Login to ECR

aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <AWS_ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com

Tag and Push
dviceocker tag microser:local <AWS_ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/microservice-repo:latest
docker push <AWS_ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/microservice-repo:latest
3. Infrastructure Deployment (Terraform)
Initialize Terraform
cd infrastructure
terraform init
Apply Infrastructure
terraform apply -auto-approve
This creates:

ECS Cluster

Task Definition

Security Groups

ALB + Listener

Target Group

4. Access the Application
After successful deployment, Terraform outputs:
alb_dns = "assessment-alb-xxxx.us-east-1.elb.amazonaws.com"
Open in browser:
http://assessment-alb-xxxx.us-east-1.elb.amazonaws.com
Expected output:
Hello from Microservice
5. Destroy Infrastructure

To avoid AWS charge
5. Destroy Infrastructure

To avoid AWS charge

6. Key AWS Components Used
ECS Fargate

Runs containers without managing servers.

ECR

Stores Docker images.

ALB

Routes traffic from users to ECS tasks.

CloudWatch Logs

Stores container logs.

Terraform

Automates and manages AWS resources.

7. Troubleshooting Notes

During deployment, common fixes applied:

Renamed Target Group to avoid name conflicts

Removed stale Terraform state entries

Deleted old ALB listeners manually when needed

These steps ensured clean, conflict-free deployments.

8. Final Result

The microservice successfully runs on AWS ECS Fargate and is reachable via ALB.

Example:
Hello from Microservice