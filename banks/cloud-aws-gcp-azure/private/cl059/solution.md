```bash
grep -n 'arn_legacy_cl059' /opt/cloud/aws/iam/oxide.json
sed -i 's|arn_legacy_cl059|arn:aws:s3:::oxide-bucket/*|g' /opt/cloud/aws/iam/oxide.json
cat /opt/cloud/aws/iam/oxide.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/oxide.json` contained a drifted/misconfigured value (`arn_legacy_cl059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
