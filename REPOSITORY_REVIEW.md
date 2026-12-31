# Packaging review

Original repository and final evidence ZIP passed archive integrity checks. Repository copies with redacted identifiers are not byte-identical raw evidence. Original files remain in the private evidence ZIP. Account number replaced with 000000000000; known ALB hostname and load-generator hostname replaced with placeholders; K7 secret name replaced. No screenshots or raw CloudTrail exports included. Resource IDs and student attribution remain; keep repository private unless reviewed for publication. Basic pattern scan is not a guarantee of absence of secrets. No live deployment, GitHub push or live calculator verification performed.

Modified copies:
- `IaC/enhanced-cloudformation.yaml`
- `IaC/inventory-self-authored.yaml`
- `Compliance/K7-proposed-policy.json`
- `Performance/PartB-peak.sh`
- `Performance/mac5013-evidence/baseline/baseline_precheck.txt`
- `Performance/mac5013-evidence/baseline/baseline_results.txt`
- `Performance/partb-results/baseline-n100-c1.txt`
- `Performance/partb-results/baseline-t600-c40.txt`
- `Performance/partb-results/cache-verification-v3.txt`
- `Performance/partb-results/cache-verification.txt`
- `Performance/partb-results/optimised-n100-c1.txt`
- `Performance/partb-results/optimised-t600-c40-final.txt`
- `Performance/partb-results/optimised-t600-c40.txt`

31 December 2026: GitHub archive compared with the reviewed university submission ZIP. README and Repository_README corrected to distinguish the repository from the complete private evidence pack; .gitignore restored; SHA256SUMS regenerated for the actual release. The original raw screenshots and audit/ALB logs remain excluded. No live deployment or push was performed.

31 December 2026: The repository was subsequently made public and signed-out access was verified. This does not establish a complete Git-history security review. Preserve private evidence separately; avoid uploading credentials, raw logs or unreviewed screenshots.
