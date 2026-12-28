```bash
grep -n 'arn_legacy_cl034' /opt/cloud/aws/iam/helix.json
sed -i 's|arn_legacy_cl034|arn:aws:s3:::helix-bucket/*|g' /opt/cloud/aws/iam/helix.json
cat /opt/cloud/aws/iam/helix.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/helix.json` contained a drifted/misconfigured value (`arn_legacy_cl034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
