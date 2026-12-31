# MAC5013 Cloud Computing Final Project

AWS Academy inventory application revision. This repository is a reviewed companion to the private university evidence ZIP, not a complete standalone application distribution.

## Results
Q2 POST workload, concurrency 40, approximately 600 seconds: baseline p95 2,560 ms and 32.28 requests/s; revised p95 20 ms and 5,860.64 requests/s. Non-2xx counts: 11,574 of 19,368 versus 2 of 3,516,382. ApacheBench failed-request counts and non-2xx counts may overlap; do not add them blindly. Results apply to this workload only.

Estimated monthly cost: USD 62.57 calculator subtotal plus USD 33.30 modelled NAT gateway = USD 95.87, under the USD 100 normal-operation cap. Variable usage and taxes may change the total. This is not actual lab spend.

## Repository guide
- `IaC/`: baseline and generated historical templates, self-authored application-tier template and original stack-resource summary. Historical templates are not standalone deployment instructions.
- `Source/`: original country SQL dump; modified PHP source was not available.
- `Performance/`: benchmark outputs, POST bodies and scripts. Some repository copies redact endpoint/host identifiers; original raw files remain in the private evidence ZIP.
- `Cost/`: saved calculator CSV and share link (not live revalidated).
- `Compliance/`: proposed K7 policy and K8 settings, neither deployed.
- `AI_Declaration.txt`: original declaration; AI also assisted with this repository packaging and README.

## Deployment: application tier only
Prerequisites: authorised AWS CLI session in us-east-1, existing VPC/private subnets, working launch template version 4 (with application code, instance profile and database connectivity), existing target group and ALB, available RDS database and Secrets Manager configuration. The self-authored template contains environment-specific IDs and a redacted account number. Replace the launch template ID, subnet IDs and target group ARN with verified values from your own lab in a local copy. Do not deploy the historical generated template as a new stack. Check existing stack and ASG names for conflicts. The original stack was Inventory-IaC-Stack; its resource summary shows CREATE_COMPLETE. Later functional testing is documented in the report; independent clean-start reproduction is not established.

From the repository root, after preparing the local copy `IaC/application-tier.local.yaml`:

```bash
aws sts get-caller-identity
aws cloudformation validate-template --template-body file://IaC/application-tier.local.yaml --region us-east-1
aws cloudformation deploy --template-file IaC/application-tier.local.yaml --stack-name Inventory-IaC-Stack --parameter-overrides DesiredInstances=0 --region us-east-1 --no-execute-changeset
```
Review the change set before execution. Only if authorised and within budget, execute the reviewed change set, then deploy an update with `DesiredInstances=1` (omit `--no-execute-changeset`). Verify stack events, ASG instance status, target health and correct Q2 response through the ALB. Capture UTC timestamps and resource ARNs. Return desired capacity to zero when finished, using a reviewed stack update. Zero capacity does not stop charges for other resources. Do not run these commands solely for evidence collection if the lab budget is exhausted.

AWS CLI reference: https://docs.aws.amazon.com/cli/latest/reference/cloudformation/deploy.html

## Performance reproduction
Use an authorised load generator with Bash, curl and ApacheBench (httpd-tools on Amazon Linux). Verify the correct Q2 response before testing. From `Performance/`, run `bash reproduce-q2.sh http://YOUR-ALB/query2.php baseline` and repeat with `optimised` after the revision. The helper is reconstructed, not the exact final benchmark command. It requests 600 seconds at concurrency 40; verify duration and raw results. `PartB-peak.sh` is historical, contains redacted host/endpoint values and a 3-million request ceiling, and is not the final test script. Do not execute it as supplied.

## Compliance and limitations
K6 timed restore and numerical RPO/RTO, C4 full tagging, independent clean-start deployment, original baseline pricing link, supplementary ALB gzip logs and modified PHP files are not verified or not supplied. K7 attachment was denied; the policy is a report-derived proposal with redacted resource identifiers. Validate IAM action/resource support and test allowed and denied calls before production use. K8 is a proposed 2,000 requests per five minutes per source IP, initially Count, then Block after validation; original Web ACL JSON unavailable. Test legitimate shared-IP traffic and controlled abusive traffic before enforcement. No new AWS deployment or measurements were performed during packaging.

## Sharing
Keep the full private evidence ZIP separate. Do not publish screenshots, raw CloudTrail exports, credentials or private keys. Review staged changes and repository history before sharing; ensure the examiner has access. See `REPOSITORY_REVIEW.md` for redactions and limitations.
