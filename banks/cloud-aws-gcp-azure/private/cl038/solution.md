```bash
grep -n 'arn_legacy_cl038' /opt/cloud/aws/iam/jet.json
sed -i 's|arn_legacy_cl038|arn:aws:s3:::jet-bucket/*|g' /opt/cloud/aws/iam/jet.json
cat /opt/cloud/aws/iam/jet.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/jet.json` contained a drifted/misconfigured value (`arn_legacy_cl038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
