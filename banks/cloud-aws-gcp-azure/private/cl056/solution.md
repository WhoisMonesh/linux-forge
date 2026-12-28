```bash
grep -n 'arn_legacy_cl056' /opt/cloud/aws/iam/onyx.json
sed -i 's|arn_legacy_cl056|arn:aws:s3:::onyx-bucket/*|g' /opt/cloud/aws/iam/onyx.json
cat /opt/cloud/aws/iam/onyx.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/onyx.json` contained a drifted/misconfigured value (`arn_legacy_cl056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
