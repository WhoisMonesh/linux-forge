```bash
grep -n 'arn_legacy_cl003' /opt/cloud/aws/iam/gamma.json
sed -i 's|arn_legacy_cl003|arn:aws:s3:::gamma-bucket/*|g' /opt/cloud/aws/iam/gamma.json
cat /opt/cloud/aws/iam/gamma.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/gamma.json` contained a drifted/misconfigured value (`arn_legacy_cl003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
