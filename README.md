# MAC5013 Cloud Computing Final Project

Khor Cai Ling | Student ID 26128900 | Sunway University
AWS lab region: us-east-1.

This repository contains the reviewed deployment artifacts and selected evidence for the inventory application. The **separate private university evidence pack** is `26128900_Khor_Cai_Ling_MAC5013_Final_Evidence_Reviewed.zip` (246 files). This repository is not the full evidence archive.

## Repository contents

| Path | Purpose |
|---|---|
| IaC/ | Baseline, enhanced and self-authored application-tier CloudFormation templates; deployment evidence |
| Performance/ | Selected baseline/revised load-test outputs, earlier peak-test script and reconstructed reproduction helper |
| Cost/ | Revised Pricing Calculator estimate and share URL |
| Compliance/ | Proposed K7 policy and K8 settings (not deployed) |
| Source/Countrydatadump.sql | Database initialization |
| AI_Declaration.txt | AI use disclosure |
| Evidence_Index.csv | Index of the separate private evidence pack; some indexed paths are not in this repository |
| SHA256SUMS.txt | Checksums of the files in this repository release, excluding the manifest itself |

## Deployment and reproduction

Use only an authorized AWS Academy lab account. Review the budget and available permissions first. The self-authored template creates an Auto Scaling group and depends on an existing launch template, subnets and target group. The historical deployment evidence records CREATE_COMPLETE; desired capacity was zero. This does not independently establish full application operation or clean-start deployment.

1. Inspect `IaC/inventory-self-authored.yaml`. Replace the redacted account number and account-specific resource identifiers with the equivalents from your authorized lab. Do not put credentials into the template. Confirm the launch template version, subnet IDs and target group ARN in the console.
2. Validate your local adapted template:

   ```bash
   aws cloudformation validate-template --template-body file://IaC/inventory-self-authored.yaml --region us-east-1
   ```

3. If permitted, deploy the adapted template with zero desired instances, after checking whether the stack and named Auto Scaling group already exist to avoid a conflict:

   ```bash
   aws cloudformation deploy --template-file IaC/inventory-self-authored.yaml --stack-name Inventory-IaC-Stack --parameter-overrides DesiredInstances=0 --region us-east-1
   aws cloudformation describe-stack-resources --stack-name Inventory-IaC-Stack --region us-east-1
   ```

   Validation does not prove deployment will succeed. Existing dependencies and permissions are required; do not delete or change existing lab resources just to run this example.
4. To reproduce the documented load-test methodology, inspect and run the helper only against your authorized lab ALB after budget approval:

   ```bash
   bash Performance/reproduce-q2.sh http://YOUR-ALB/query2.php baseline
   bash Performance/reproduce-q2.sh http://YOUR-ALB/query2.php optimised
   ```

   The helper is reconstructed, not the exact historical test command. The earlier peak script contains redacted placeholders and is not established as the final benchmark script. Complete modified PHP source is unavailable.

## Evidence and limitations

- Selected baseline and optimized raw result copies are included; some identifiers were redacted. Unmodified originals are in the private evidence pack.
- The private evidence pack includes 200 screenshots, two CloudTrail Event History exports and 11 original ALB gzip files (277,624 decoded log entries). These 213 files are intentionally excluded here because they can contain account, network and operational identifiers.
- P2/K5 logs support the report but do not independently establish scaling-trigger timing or retention compliance. Original P3 raw database test files and modified PHP source were not recovered.
- K6 logical restore recorded 0 seconds at whole-second resolution, with 214 matching records and matching table checksums; full numerical RPO/RTO remain unverified; C4 complete tagging is unverified.
- K7 JSON and K8 settings are proposed configurations, not deployment evidence.
- Independent clean-start CloudFormation reproduction and the original baseline calculator share URL remain unverified/unavailable, respectively. The revised calculator URL is provided.
- See the separately submitted report for the full traceability table, cost figures, PDPA discussion and lab budget limitations.

## Security and submission

This repository is public; signed-out access was verified on 31 December 2026, so an assessor does not need a collaborator invitation. The separate original evidence archive must remain private. Public visibility is not a security certification; review the complete Git history before broader circulation. Do not commit credentials, private keys, or the original screenshots/audit logs. `Security_Review.txt` summarizes the earlier screening of the **private evidence pack**; it does not certify this repository or guarantee that all sensitive information was detected. `REPOSITORY_REVIEW.md` lists the redacted copies. Preserve original evidence in the separately submitted private ZIP. The report and 10-minute implementation video are separate submission items.

No new AWS deployment or measurements were performed during this documentation update. Public access was verified separately; the full Git history has not been security-audited.
