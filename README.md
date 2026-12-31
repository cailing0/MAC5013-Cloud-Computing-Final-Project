# MAC5013 final evidence pack — university submission only
Consolidated from eight supplied ZIP archives. Original evidence bytes preserved for included files; exact duplicates omitted using SHA-256. Evidence_Index.csv maps sources to retained paths. K7 JSON and K8 settings were extracted from the latest report, not recovered from AWS. No new deployment or measurements were performed.

## Evidence limitations
- K6: logical recovery documented; exact restore timing, RPO/RTO and instance-level restore not verified.
- C4: complete tagging not verified.
- K7: proposed policy, attachment denied; not deployed. K8: proposed rate limit, not deployed; original Web ACL JSON unavailable.
- CloudFormation: original template included; existing dependencies required; independent clean-start reproduction not tested here.
- Earlier peak script is not independently established as the exact final benchmark script.
- Original baseline calculator link, standalone modified PHP files and original P3 database test files were not located in these archives. Revised calculator link is included but not live validated.
- An OCR and credential-pattern review was completed on the archive screenshots and embedded report images; see Security_Review.txt. Manual visual verification remains necessary before external sharing.
- This archive is not intended for public GitHub upload. Audit logs and account/resource identifiers may be sensitive. Review before sharing; rotate any exposed credentials.
- Report PDF, video and viva are separate deliverables. Actual lab spending and word count are not verified by this archive.
- AI assistance: consolidation, indexing and report-derived configuration extraction were performed with ChatGPT; original AI declaration is retained. Student should review and confirm.

## P2/K5 evidence update
Eleven original ALB gzip files recovered from the student’s Downloads archive, preserved byte-for-byte in Performance/P2-ALB-Raw-Logs/. All gzip streams decoded successfully; 277624 log entries counted. This supports P2 and K5; does not independently establish scaling trigger timing or retention compliance. Raw logs contain network and account identifiers; private submission only. Total packaged files: 246.

## Final submission
This reviewed 246-file archive supersedes the previous v2 ZIP. Original test files, screenshots and compressed ALB logs are unchanged. Submit the evidence ZIP privately; publish only reviewed files to the private repository as required. Lecturer access and the separate 10-minute video remain unverified.
