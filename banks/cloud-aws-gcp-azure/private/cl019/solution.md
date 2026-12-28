```bash
grep -n 'arn_legacy_cl019' /opt/cloud/aws/iam/core.json
sed -i 's|arn_legacy_cl019|arn:aws:s3:::core-bucket/*|g' /opt/cloud/aws/iam/core.json
cat /opt/cloud/aws/iam/core.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/core.json` contained a drifted/misconfigured value (`arn_legacy_cl019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
