\# MAC5013 Cloud Computing Final Project



\## Project Overview



This project implements and evaluates a multi-tier inventory application using Amazon Web Services (AWS). The project covers baseline deployment, performance optimisation, security, compliance and cost estimation.



\## AWS Architecture



\- Amazon EC2 application servers

\- Application Load Balancer

\- Amazon EC2 Auto Scaling

\- Amazon RDS for MySQL

\- AWS Secrets Manager

\- Amazon VPC and security groups

\- Amazon CloudWatch

\- AWS CloudTrail

\- Amazon S3

\- AWS CloudFormation



\## Repository Structure



| Folder | Description |

|---|---|

| IaC | Baseline, enhanced and self-authored CloudFormation templates and deployment evidence |

| Performance | Baseline and optimised benchmark results and cache verification |

| Compliance | CloudTrail audit evidence |

| Cost | AWS Pricing Calculator estimate |

| Screenshots | Implementation and testing evidence |



\## Deployment Instructions



1\. Start the AWS Academy Learner Lab.

2\. Select the US East (N. Virginia) region.

3\. Review the CloudFormation templates and update environment-specific parameters.

4\. Configure the required networking, security groups and IAM permissions.

5\. Configure the RDS MySQL database and Secrets Manager integration.

6\. Deploy the inventory application and configure the Application Load Balancer and Auto Scaling group.

7\. Verify application connectivity and database queries.

8\. Conduct performance testing and review CloudWatch metrics.



The exported templates provide architecture references. Full clean-environment deployment has not been verified.



\## Testing and Validation



Performance testing was conducted using ApacheBench and curl. Baseline and optimised results are provided in the Performance folder.



The baseline AWS Academy Capstone achieved 35/35.



\## Implementation Limitations



Certain operations were restricted by AWS Academy permissions, including database restoration and selected IAM operations. Outstanding verification requirements are documented in the final technical report.



\## Security



AWS credentials, private SSH keys and database passwords must not be committed to the repository. Audit evidence and screenshots must be reviewed and sanitised before public distribution.



\## Cost Management



The estimated infrastructure cost is documented in the Cost folder. Unnecessary AWS resources should be stopped or removed after testing to minimise expenditure.



\## Author



Khor Cai Ling



MAC5013 Cloud Computing



Sunway University

