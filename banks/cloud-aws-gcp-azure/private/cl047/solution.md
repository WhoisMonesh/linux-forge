```bash
grep -n 'arn_legacy_cl047' /opt/cloud/aws/iam/meadow.json
sed -i 's|arn_legacy_cl047|arn:aws:s3:::meadow-bucket/*|g' /opt/cloud/aws/iam/meadow.json
cat /opt/cloud/aws/iam/meadow.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/meadow.json` contained a drifted/misconfigured value (`arn_legacy_cl047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
