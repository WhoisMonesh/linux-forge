```bash
grep -n 'arn_legacy_cl029' /opt/cloud/aws/iam/frost.json
sed -i 's|arn_legacy_cl029|arn:aws:s3:::frost-bucket/*|g' /opt/cloud/aws/iam/frost.json
cat /opt/cloud/aws/iam/frost.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/frost.json` contained a drifted/misconfigured value (`arn_legacy_cl029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
