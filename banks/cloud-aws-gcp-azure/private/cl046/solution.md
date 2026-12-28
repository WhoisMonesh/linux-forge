```bash
grep -n 'arn_legacy_cl046' /opt/cloud/aws/iam/matrix.json
sed -i 's|arn_legacy_cl046|arn:aws:s3:::matrix-bucket/*|g' /opt/cloud/aws/iam/matrix.json
cat /opt/cloud/aws/iam/matrix.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/matrix.json` contained a drifted/misconfigured value (`arn_legacy_cl046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
