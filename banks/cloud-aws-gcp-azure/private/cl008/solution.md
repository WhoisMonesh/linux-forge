```bash
grep -n 'arn_legacy_cl008' /opt/cloud/aws/iam/omega.json
sed -i 's|arn_legacy_cl008|arn:aws:s3:::omega-bucket/*|g' /opt/cloud/aws/iam/omega.json
cat /opt/cloud/aws/iam/omega.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/omega.json` contained a drifted/misconfigured value (`arn_legacy_cl008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
