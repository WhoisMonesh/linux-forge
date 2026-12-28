```bash
grep -n 'arn_legacy_cl012' /opt/cloud/aws/iam/bridge.json
sed -i 's|arn_legacy_cl012|arn:aws:s3:::bridge-bucket/*|g' /opt/cloud/aws/iam/bridge.json
cat /opt/cloud/aws/iam/bridge.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/bridge.json` contained a drifted/misconfigured value (`arn_legacy_cl012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
