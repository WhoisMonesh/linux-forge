```bash
grep -n 'arn_legacy_cl017' /opt/cloud/aws/iam/cobalt.json
sed -i 's|arn_legacy_cl017|arn:aws:s3:::cobalt-bucket/*|g' /opt/cloud/aws/iam/cobalt.json
cat /opt/cloud/aws/iam/cobalt.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/cobalt.json` contained a drifted/misconfigured value (`arn_legacy_cl017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
