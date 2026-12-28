```bash
grep -n 'arn_legacy_cl010' /opt/cloud/aws/iam/atlas.json
sed -i 's|arn_legacy_cl010|arn:aws:s3:::atlas-bucket/*|g' /opt/cloud/aws/iam/atlas.json
cat /opt/cloud/aws/iam/atlas.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/atlas.json` contained a drifted/misconfigured value (`arn_legacy_cl010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
