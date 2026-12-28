```bash
grep -n 'arn_legacy_cl048' /opt/cloud/aws/iam/mercury.json
sed -i 's|arn_legacy_cl048|arn:aws:s3:::mercury-bucket/*|g' /opt/cloud/aws/iam/mercury.json
cat /opt/cloud/aws/iam/mercury.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/mercury.json` contained a drifted/misconfigured value (`arn_legacy_cl048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
