```bash
grep -n 'arn_legacy_cl015' /opt/cloud/aws/iam/cipher.json
sed -i 's|arn_legacy_cl015|arn:aws:s3:::cipher-bucket/*|g' /opt/cloud/aws/iam/cipher.json
cat /opt/cloud/aws/iam/cipher.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/cipher.json` contained a drifted/misconfigured value (`arn_legacy_cl015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
