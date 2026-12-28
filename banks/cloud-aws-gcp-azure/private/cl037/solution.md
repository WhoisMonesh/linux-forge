```bash
grep -n 'arn_legacy_cl037' /opt/cloud/aws/iam/jade.json
sed -i 's|arn_legacy_cl037|arn:aws:s3:::jade-bucket/*|g' /opt/cloud/aws/iam/jade.json
cat /opt/cloud/aws/iam/jade.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/jade.json` contained a drifted/misconfigured value (`arn_legacy_cl037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
