
## Python DevOps Application with Terraform & Jenkins (Multi-AZ)

 **Terraform-based AWS infrastructure (Multi-AZ)**,  **Jenkins CI/CD pipeline**.

## **infrastructure**
- **Reusable Terraform modules**
- **Environment-based deployments**
- **Automated CI/CD pipeline**

---

## 🧱 Architecture Overview

**level flow:**

1. Python application runs inside a Docker container
2. Infrastructure is provisioned using Terraform:
   - VPC with Multi-AZ subnets
   - Application Load Balancer (ALB)
   - Auto Scaling Group (ASG)
3. Jenkins pipeline:
   - Builds Docker image
   - Initializes Terraform
   - Plans & applies infrastructure changes

---

