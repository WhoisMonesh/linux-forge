```bash
grep -n 'arn_legacy_cl045' /opt/cloud/aws/iam/lunar.json
sed -i 's|arn_legacy_cl045|arn:aws:s3:::lunar-bucket/*|g' /opt/cloud/aws/iam/lunar.json
cat /opt/cloud/aws/iam/lunar.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/lunar.json` contained a drifted/misconfigured value (`arn_legacy_cl045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
