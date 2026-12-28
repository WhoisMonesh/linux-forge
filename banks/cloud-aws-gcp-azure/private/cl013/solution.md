```bash
grep -n 'arn_legacy_cl013' /opt/cloud/aws/iam/carbon.json
sed -i 's|arn_legacy_cl013|arn:aws:s3:::carbon-bucket/*|g' /opt/cloud/aws/iam/carbon.json
cat /opt/cloud/aws/iam/carbon.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/carbon.json` contained a drifted/misconfigured value (`arn_legacy_cl013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
