```bash
grep -n 'arn_legacy_cl058' /opt/cloud/aws/iam/origin.json
sed -i 's|arn_legacy_cl058|arn:aws:s3:::origin-bucket/*|g' /opt/cloud/aws/iam/origin.json
cat /opt/cloud/aws/iam/origin.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/origin.json` contained a drifted/misconfigured value (`arn_legacy_cl058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
