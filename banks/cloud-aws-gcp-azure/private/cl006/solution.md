```bash
grep -n 'arn_legacy_cl006' /opt/cloud/aws/iam/zeta.json
sed -i 's|arn_legacy_cl006|arn:aws:s3:::zeta-bucket/*|g' /opt/cloud/aws/iam/zeta.json
cat /opt/cloud/aws/iam/zeta.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/zeta.json` contained a drifted/misconfigured value (`arn_legacy_cl006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
