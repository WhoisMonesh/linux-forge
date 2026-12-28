```bash
grep -n 'arn_legacy_cl025' /opt/cloud/aws/iam/falcon.json
sed -i 's|arn_legacy_cl025|arn:aws:s3:::falcon-bucket/*|g' /opt/cloud/aws/iam/falcon.json
cat /opt/cloud/aws/iam/falcon.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/falcon.json` contained a drifted/misconfigured value (`arn_legacy_cl025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
