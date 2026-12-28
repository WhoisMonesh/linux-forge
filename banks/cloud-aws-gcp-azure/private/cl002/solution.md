```bash
grep -n 'arn_legacy_cl002' /opt/cloud/aws/iam/beta.json
sed -i 's|arn_legacy_cl002|arn:aws:s3:::beta-bucket/*|g' /opt/cloud/aws/iam/beta.json
cat /opt/cloud/aws/iam/beta.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/beta.json` contained a drifted/misconfigured value (`arn_legacy_cl002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
