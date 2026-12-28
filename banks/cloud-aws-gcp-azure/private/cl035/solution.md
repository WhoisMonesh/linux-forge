```bash
grep -n 'arn_legacy_cl035' /opt/cloud/aws/iam/horizon.json
sed -i 's|arn_legacy_cl035|arn:aws:s3:::horizon-bucket/*|g' /opt/cloud/aws/iam/horizon.json
cat /opt/cloud/aws/iam/horizon.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/horizon.json` contained a drifted/misconfigured value (`arn_legacy_cl035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
