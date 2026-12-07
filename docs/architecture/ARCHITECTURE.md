# AWS Enterprise Web Platform — Architecture

## 1. Project Overview

This project demonstrates an enterprise-style, highly available web application hosted on AWS.

The application uses a Java Spring Boot backend, HTML/CSS/JavaScript frontend, and PostgreSQL database.

AWS infrastructure will be provisioned and managed using Terraform.

## 2. Application Technology Stack

- Frontend: HTML, CSS, JavaScript
- Backend: Java Spring Boot
- Database: PostgreSQL
- Infrastructure as Code: Terraform

## 3. AWS Services

| Layer | AWS Service | Responsibility |
|---|---|---|
| DNS | Route 53 | Domain name resolution |
| CDN | CloudFront | Global content delivery and caching |
| Frontend | Amazon S3 | Static frontend hosting |
| Networking | Amazon VPC | Network isolation |
| Load Balancing | Application Load Balancer | Distributes incoming application traffic |
| Compute | Amazon EC2 | Runs Spring Boot application |
| Scaling | Auto Scaling Group | Automatically adjusts EC2 capacity |
| Database | Amazon RDS PostgreSQL | Persistent application data |
| Security | AWS WAF | Web application protection |
| Identity | AWS IAM | Access and permission management |
| Encryption | AWS KMS | Encryption key management |
| Monitoring | Amazon CloudWatch | Metrics, logs and alarms |
| Auditing | AWS CloudTrail | API activity auditing |
| Administration | Systems Manager Session Manager | Secure EC2 access |

## 4. Network Architecture

The application will use one VPC across two Availability Zones.

### Public Subnets

- Internet-facing Application Load Balancer.
- Public NAT Gateway may be evaluated if outbound internet access is required.

### Private Application Subnets

- EC2 instances running Spring Boot.
- No public IP addresses.
- Secure administration through Systems Manager Session Manager.

### Private Database Subnets

- Amazon RDS PostgreSQL.
- No public accessibility.
- Database access restricted to the application security group.

### Availability Zone Design

- Two Availability Zones for application availability.
- Application instances distributed across both AZs.
- ALB spans both public subnets.
- RDS initially uses Single-AZ to control development costs.

## 5. Application Request Flow

1. Customer accesses the application using its domain name.
2. Route 53 resolves the domain.
3. CloudFront receives the request.
4. Static frontend files are served from Amazon S3.
5. Dynamic API requests are forwarded to the Application Load Balancer.
6. ALB forwards requests to healthy EC2 instances.
7. Spring Boot processes application requests.
8. Backend communicates with RDS PostgreSQL.
9. Response is returned to the customer.

## 6. High Availability and Scaling

- Application Load Balancer distributes requests across healthy targets.
- Auto Scaling Group maintains the desired EC2 capacity.
- Instances are distributed across two Availability Zones.
- Health checks detect unhealthy application instances.
- Scaling policies adjust capacity based on configured metrics.

## 7. Security Design

- EC2 instances will not have public IP addresses.
- RDS will not be publicly accessible.
- Security groups will restrict communication between application layers.
- IAM policies will follow least-privilege principles.
- AWS WAF will protect the application against common web attacks.
- KMS will support encryption requirements.
- CloudTrail and CloudWatch will provide auditing and monitoring.

## 8. Cost Optimization

- Avoid unnecessary NAT Gateway usage during initial development.
- Use an S3 Gateway VPC Endpoint where appropriate.
- Deploy resources only when required.
- Use Terraform destroy after development sessions.
- Review AWS billing and remove leftover resources.
- Use Single-AZ RDS for initial development.

## 9. Current Project Status

Architecture design is documented.

AWS infrastructure deployment has not started.

All architecture components and network decisions remain planned until implementation and testing are complete.
