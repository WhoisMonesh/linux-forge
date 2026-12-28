```bash
grep -n 'arn_legacy_cl057' /opt/cloud/aws/iam/orbit.json
sed -i 's|arn_legacy_cl057|arn:aws:s3:::orbit-bucket/*|g' /opt/cloud/aws/iam/orbit.json
cat /opt/cloud/aws/iam/orbit.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/orbit.json` contained a drifted/misconfigured value (`arn_legacy_cl057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
