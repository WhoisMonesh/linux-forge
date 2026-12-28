```bash
grep -n 'arn_legacy_cl040' /opt/cloud/aws/iam/kite.json
sed -i 's|arn_legacy_cl040|arn:aws:s3:::kite-bucket/*|g' /opt/cloud/aws/iam/kite.json
cat /opt/cloud/aws/iam/kite.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/kite.json` contained a drifted/misconfigured value (`arn_legacy_cl040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
