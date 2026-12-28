```bash
grep -n 'arn_legacy_cl055' /opt/cloud/aws/iam/oasis.json
sed -i 's|arn_legacy_cl055|arn:aws:s3:::oasis-bucket/*|g' /opt/cloud/aws/iam/oasis.json
cat /opt/cloud/aws/iam/oasis.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/oasis.json` contained a drifted/misconfigured value (`arn_legacy_cl055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
