```bash
grep -n 'arn_legacy_cl021' /opt/cloud/aws/iam/drift.json
sed -i 's|arn_legacy_cl021|arn:aws:s3:::drift-bucket/*|g' /opt/cloud/aws/iam/drift.json
cat /opt/cloud/aws/iam/drift.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/drift.json` contained a drifted/misconfigured value (`arn_legacy_cl021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
