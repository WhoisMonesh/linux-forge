```bash
grep -n 'arn_legacy_cl009' /opt/cloud/aws/iam/apex.json
sed -i 's|arn_legacy_cl009|arn:aws:s3:::apex-bucket/*|g' /opt/cloud/aws/iam/apex.json
cat /opt/cloud/aws/iam/apex.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/apex.json` contained a drifted/misconfigured value (`arn_legacy_cl009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
