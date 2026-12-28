```bash
grep -n 'arn_legacy_cl039' /opt/cloud/aws/iam/kernel.json
sed -i 's|arn_legacy_cl039|arn:aws:s3:::kernel-bucket/*|g' /opt/cloud/aws/iam/kernel.json
cat /opt/cloud/aws/iam/kernel.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/kernel.json` contained a drifted/misconfigured value (`arn_legacy_cl039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
