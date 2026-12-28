```bash
grep -n 'arn_legacy_cl033' /opt/cloud/aws/iam/harbor.json
sed -i 's|arn_legacy_cl033|arn:aws:s3:::harbor-bucket/*|g' /opt/cloud/aws/iam/harbor.json
cat /opt/cloud/aws/iam/harbor.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/harbor.json` contained a drifted/misconfigured value (`arn_legacy_cl033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
