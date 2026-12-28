```bash
grep -n 'arn_legacy_cl007' /opt/cloud/aws/iam/theta.json
sed -i 's|arn_legacy_cl007|arn:aws:s3:::theta-bucket/*|g' /opt/cloud/aws/iam/theta.json
cat /opt/cloud/aws/iam/theta.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/theta.json` contained a drifted/misconfigured value (`arn_legacy_cl007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
