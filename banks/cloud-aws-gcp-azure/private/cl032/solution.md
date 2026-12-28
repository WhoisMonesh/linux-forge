```bash
grep -n 'arn_legacy_cl032' /opt/cloud/aws/iam/granite.json
sed -i 's|arn_legacy_cl032|arn:aws:s3:::granite-bucket/*|g' /opt/cloud/aws/iam/granite.json
cat /opt/cloud/aws/iam/granite.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/granite.json` contained a drifted/misconfigured value (`arn_legacy_cl032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
