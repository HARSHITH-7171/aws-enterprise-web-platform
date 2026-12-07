# AWS Enterprise Web Platform — Architecture Decisions

This document records the major technical decisions made during the design of the AWS Enterprise Web Platform.

These decisions are currently planned and may be revised during implementation.

## ADR-001: Use Amazon CloudFront as the CDN

**Decision:** Use CloudFront as the entry point for application content delivery.

**Reasoning:**
- Reduces latency through edge locations.
- Supports caching of static frontend assets.
- Supports multiple origins for frontend and backend traffic.
- Integrates with AWS WAF and ACM.

**Planned configuration:**
- S3 origin for frontend content.
- ALB origin for backend API requests.
- Origin Access Control (OAC) for private S3 access.

## ADR-002: Store Frontend Assets in Amazon S3

**Decision:** Use S3 to store static frontend files.

**Reasoning:**
- Durable and scalable object storage.
- No need to maintain frontend web servers.
- Integrates directly with CloudFront.
- Private bucket access can be enforced through OAC.

## ADR-003: Use an Application Load Balancer

**Decision:** Use an internet-facing Application Load Balancer in public subnets.

**Reasoning:**
- Distributes incoming requests across application instances.
- Performs health checks on registered targets.
- Supports HTTPS termination.
- Integrates with EC2 Auto Scaling.

## ADR-004: Run EC2 Instances in Private Subnets

**Decision:** Deploy Spring Boot application instances in private application subnets.

**Reasoning:**
- Prevent