```bash
grep -n 'arn_legacy_cl041' /opt/cloud/aws/iam/lantern.json
sed -i 's|arn_legacy_cl041|arn:aws:s3:::lantern-bucket/*|g' /opt/cloud/aws/iam/lantern.json
cat /opt/cloud/aws/iam/lantern.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/lantern.json` contained a drifted/misconfigured value (`arn_legacy_cl041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
