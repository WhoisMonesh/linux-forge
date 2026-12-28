```bash
grep -n 'arn_legacy_cl054' /opt/cloud/aws/iam/nova.json
sed -i 's|arn_legacy_cl054|arn:aws:s3:::nova-bucket/*|g' /opt/cloud/aws/iam/nova.json
cat /opt/cloud/aws/iam/nova.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/nova.json` contained a drifted/misconfigured value (`arn_legacy_cl054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
