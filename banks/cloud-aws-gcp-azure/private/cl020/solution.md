```bash
grep -n 'arn_legacy_cl020' /opt/cloud/aws/iam/crown.json
sed -i 's|arn_legacy_cl020|arn:aws:s3:::crown-bucket/*|g' /opt/cloud/aws/iam/crown.json
cat /opt/cloud/aws/iam/crown.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/crown.json` contained a drifted/misconfigured value (`arn_legacy_cl020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
