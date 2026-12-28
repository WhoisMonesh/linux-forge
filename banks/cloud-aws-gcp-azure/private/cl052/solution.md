```bash
grep -n 'arn_legacy_cl052' /opt/cloud/aws/iam/nimbus.json
sed -i 's|arn_legacy_cl052|arn:aws:s3:::nimbus-bucket/*|g' /opt/cloud/aws/iam/nimbus.json
cat /opt/cloud/aws/iam/nimbus.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/nimbus.json` contained a drifted/misconfigured value (`arn_legacy_cl052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
