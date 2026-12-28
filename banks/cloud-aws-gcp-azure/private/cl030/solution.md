```bash
grep -n 'arn_legacy_cl030' /opt/cloud/aws/iam/fusion.json
sed -i 's|arn_legacy_cl030|arn:aws:s3:::fusion-bucket/*|g' /opt/cloud/aws/iam/fusion.json
cat /opt/cloud/aws/iam/fusion.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/fusion.json` contained a drifted/misconfigured value (`arn_legacy_cl030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
