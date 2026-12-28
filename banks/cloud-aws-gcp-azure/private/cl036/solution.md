```bash
grep -n 'arn_legacy_cl036' /opt/cloud/aws/iam/iron.json
sed -i 's|arn_legacy_cl036|arn:aws:s3:::iron-bucket/*|g' /opt/cloud/aws/iam/iron.json
cat /opt/cloud/aws/iam/iron.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/iron.json` contained a drifted/misconfigured value (`arn_legacy_cl036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
