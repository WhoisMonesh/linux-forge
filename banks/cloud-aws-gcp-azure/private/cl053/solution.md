```bash
grep -n 'arn_legacy_cl053' /opt/cloud/aws/iam/node.json
sed -i 's|arn_legacy_cl053|arn:aws:s3:::node-bucket/*|g' /opt/cloud/aws/iam/node.json
cat /opt/cloud/aws/iam/node.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/node.json` contained a drifted/misconfigured value (`arn_legacy_cl053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
