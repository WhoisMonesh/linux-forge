```bash
grep -n 'arn_legacy_cl001' /opt/cloud/aws/iam/alpha.json
sed -i 's|arn_legacy_cl001|arn:aws:s3:::alpha-bucket/*|g' /opt/cloud/aws/iam/alpha.json
cat /opt/cloud/aws/iam/alpha.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/alpha.json` contained a drifted/misconfigured value (`arn_legacy_cl001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
