# MAC5013 Cloud Computing Final Project

## Student Information

- **Name:** Khor Cai Ling
- **Student ID:** 26128900
- **Module:** MAC5013 Cloud Computing
- **Programme:** Master in Advanced Computing
- **University:** Sunway University
- **AWS Region:** US East (N. Virginia) — us-east-1

## 1. Project Overview

This project focuses on the migration and optimisation of a multi-tier inventory application using Amazon Web Services (AWS). The implementation covers application deployment, performance evaluation, scalability, security, compliance and cost management.

The baseline and enhanced configurations were evaluated to identify improvements and limitations within the AWS Learner Lab environment.

## 2. AWS Architecture

The project uses the following AWS services:

- Amazon EC2
- Application Load Balancer
- EC2 Auto Scaling
- Amazon RDS for MySQL
- Amazon Virtual Private Cloud
- AWS Secrets Manager
- AWS Identity and Access Management
- Amazon CloudWatch
- AWS CloudTrail
- Amazon S3
- AWS CloudFormation
- AWS Pricing Calculator

## 3. Project Implementation

### Part A — Baseline Deployment

The inventory application was deployed using EC2, an Application Load Balancer, an Auto Scaling group and an Amazon RDS MySQL database. Database credentials were managed through AWS Secrets Manager.

### Part B — Performance and Resilience

ApacheBench and curl were used to evaluate application response times, concurrent requests and caching behaviour. Auto Scaling activities and CloudWatch monitoring were also examined.

Baseline and optimised performance results are provided in the separate submission evidence package.

### Part C — Security and Compliance

Security measures included network access controls, private database access, credential management and AWS CloudTrail event monitoring.

Certain administrative and recovery operations were restricted by AWS Learner Lab permissions. These limitations are documented in the technical report.

### Part D — Cost Optimisation

AWS Pricing Calculator was used to estimate infrastructure costs in the us-east-1 region. The cost analysis considers compute, database, networking, monitoring and storage services.

Resource tagging and shutdown procedures were considered to reduce unnecessary expenditure.

## 4. Repository Structure

| File | Description |
| --- | --- |
| IaC/baseline-cloudformation.yaml | Baseline infrastructure template |
| IaC/enhanced-cloudformation.yaml | Enhanced infrastructure template |
| IaC/inventory-self-authored.yaml | Application-tier CloudFormation template |
| Source/Countrydatadump.sql | Inventory database initialisation script |
| README.md | Project documentation |

## 5. Infrastructure as Code

AWS CloudFormation was used to represent the infrastructure configuration.

The application-tier template was validated and deployed through the AWS CLI.

- Stack name: Inventory-IaC-Stack
- Resource name: Inventory-IaC-ASG
- Deployment status: CREATE_COMPLETE
- Desired instance capacity during deployment: 0

The zero-instance configuration demonstrated resource provisioning without launching additional EC2 instances.

This deployment does not independently demonstrate the operation of the complete application.

## 6. Template Validation

The enhanced infrastructure template can be checked using:

```bash
aws cloudformation validate-template \
  --template-body file://IaC/enhanced-cloudformation.yaml \
  --region us-east-1
```

The application-tier template can be checked using:

```bash
aws cloudformation validate-template \
  --template-body file://IaC/inventory-self-authored.yaml \
  --region us-east-1
```

Deployment requires valid AWS credentials, appropriate permissions and the referenced AWS resources.

## 7. Supporting Evidence

The separate assignment submission package contains:

- Implementation screenshots
- Baseline and optimised performance results
- Caching verification results
- CloudTrail event history
- CloudFormation deployment evidence
- AWS cost estimation
- Infrastructure templates
- Database initialisation script

## 8. Security and Limitations

AWS credentials, private SSH keys and database passwords must not be committed to this repository.

Raw audit logs and implementation screenshots are maintained separately because they may contain account-specific information.

The repository contains infrastructure templates and the database initialisation script. It does not currently contain the complete PHP application source or executable performance testing scripts.

Some infrastructure configurations depend on existing AWS Learner Lab resources and permissions.

## 9. References

- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS CloudFormation](https://docs.aws.amazon.com/cloudformation/)
- [Amazon EC2 Auto Scaling](https://docs.aws.amazon.com/autoscaling/)
- [Amazon RDS](https://docs.aws.amazon.com/rds/)
- [AWS CloudTrail](https://docs.aws.amazon.com/cloudtrail/)
- [AWS Pricing Calculator](https://calculator.aws/)

## 10. Academic Purpose

This repository supports the MAC5013 Cloud Computing final project at Sunway University. It documents the infrastructure configuration, implementation approach and evaluation of the AWS inventory application.
