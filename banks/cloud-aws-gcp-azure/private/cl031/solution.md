```bash
grep -n 'arn_legacy_cl031' /opt/cloud/aws/iam/glide.json
sed -i 's|arn_legacy_cl031|arn:aws:s3:::glide-bucket/*|g' /opt/cloud/aws/iam/glide.json
cat /opt/cloud/aws/iam/glide.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/glide.json` contained a drifted/misconfigured value (`arn_legacy_cl031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
