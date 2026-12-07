
# AWS Enterprise Web Platform

A production-style enterprise web application hosted on AWS, built using Terraform, Java Spring Boot, and AWS cloud services.

## Project Overview

This project demonstrates how to design, build, deploy, and operate a scalable, secure, and highly available enterprise web application on AWS.

The platform includes a Java Spring Boot backend, a web frontend, a PostgreSQL database, and AWS infrastructure provisioned using Terraform.

## Project Objectives

- Design a secure AWS network using VPC and subnets.
- Deploy application workloads using EC2 and Auto Scaling.
- Distribute application traffic using an Application Load Balancer.
- Host static frontend content using Amazon S3 and CloudFront.
- Use Amazon RDS PostgreSQL for persistent data storage.
- Implement security using IAM, AWS WAF, and encryption.
- Configure monitoring and logging using Amazon CloudWatch.
- Automate infrastructure provisioning using Terraform.
- Understand production-level troubleshooting and operations.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Backend | Java, Spring Boot |
| Frontend | HTML, CSS, JavaScript |
| Database | PostgreSQL, Amazon RDS |
| Containers | Docker |
| Version Control | Git, GitHub |
| Monitoring | Amazon CloudWatch |

## Planned AWS Architecture

```text
                  Users
                    |
                 Route 53
                    |
                CloudFront
                    |
          +---------+---------+
          |                   |
      Amazon S3          Application
      Frontend            Load Balancer
                              |
                         EC2 Instances
                         Auto Scaling
                              |
                       Spring Boot APIs
                              |
                         Amazon RDS
                         PostgreSQL
```

The application will run inside a custom Amazon VPC with public and private subnets.

## Repository Structure

```text
application/
  backend/
  frontend/

infrastructure/
  terraform/

docs/
  architecture/
  decisions/

scripts/
tests/
```

## Security Considerations

- Follow the principle of least privilege.
- Store credentials outside source code.
- Use encryption for sensitive data.
- Restrict database access to application workloads.
- Apply appropriate network security controls.
- Never commit production credentials or confidential information.

## Project Status

**Current phase:** Initial repository setup and architecture planning.

Infrastructure deployment and application development are planned next.

## Learning Outcomes

This project aims to develop practical skills in:

- AWS infrastructure architecture
- Cloud networking and security
- Terraform and Infrastructure as Code
- Application deployment and troubleshooting
- Monitoring and operational best practices
