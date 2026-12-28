```bash
grep -n 'arn_legacy_cl027' /opt/cloud/aws/iam/flare.json
sed -i 's|arn_legacy_cl027|arn:aws:s3:::flare-bucket/*|g' /opt/cloud/aws/iam/flare.json
cat /opt/cloud/aws/iam/flare.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/flare.json` contained a drifted/misconfigured value (`arn_legacy_cl027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
