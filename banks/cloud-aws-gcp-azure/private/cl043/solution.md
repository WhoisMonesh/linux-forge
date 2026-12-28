```bash
grep -n 'arn_legacy_cl043' /opt/cloud/aws/iam/legacy.json
sed -i 's|arn_legacy_cl043|arn:aws:s3:::legacy-bucket/*|g' /opt/cloud/aws/iam/legacy.json
cat /opt/cloud/aws/iam/legacy.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/legacy.json` contained a drifted/misconfigured value (`arn_legacy_cl043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
