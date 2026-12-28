```bash
grep -n 'arn_legacy_cl005' /opt/cloud/aws/iam/epsilon.json
sed -i 's|arn_legacy_cl005|arn:aws:s3:::epsilon-bucket/*|g' /opt/cloud/aws/iam/epsilon.json
cat /opt/cloud/aws/iam/epsilon.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/epsilon.json` contained a drifted/misconfigured value (`arn_legacy_cl005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
