```bash
grep -n 'arn_legacy_cl044' /opt/cloud/aws/iam/lens.json
sed -i 's|arn_legacy_cl044|arn:aws:s3:::lens-bucket/*|g' /opt/cloud/aws/iam/lens.json
cat /opt/cloud/aws/iam/lens.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/lens.json` contained a drifted/misconfigured value (`arn_legacy_cl044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
