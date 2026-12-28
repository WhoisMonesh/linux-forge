```bash
grep -n 'arn_legacy_cl028' /opt/cloud/aws/iam/forge.json
sed -i 's|arn_legacy_cl028|arn:aws:s3:::forge-bucket/*|g' /opt/cloud/aws/iam/forge.json
cat /opt/cloud/aws/iam/forge.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/forge.json` contained a drifted/misconfigured value (`arn_legacy_cl028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
