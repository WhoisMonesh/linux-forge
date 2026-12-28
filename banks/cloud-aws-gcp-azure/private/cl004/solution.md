```bash
grep -n 'arn_legacy_cl004' /opt/cloud/aws/iam/delta.json
sed -i 's|arn_legacy_cl004|arn:aws:s3:::delta-bucket/*|g' /opt/cloud/aws/iam/delta.json
cat /opt/cloud/aws/iam/delta.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/delta.json` contained a drifted/misconfigured value (`arn_legacy_cl004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
