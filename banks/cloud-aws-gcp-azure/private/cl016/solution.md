```bash
grep -n 'arn_legacy_cl016' /opt/cloud/aws/iam/cloud.json
sed -i 's|arn_legacy_cl016|arn:aws:s3:::cloud-bucket/*|g' /opt/cloud/aws/iam/cloud.json
cat /opt/cloud/aws/iam/cloud.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/cloud.json` contained a drifted/misconfigured value (`arn_legacy_cl016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
