```bash
grep -n 'arn_legacy_cl050' /opt/cloud/aws/iam/meteor.json
sed -i 's|arn_legacy_cl050|arn:aws:s3:::meteor-bucket/*|g' /opt/cloud/aws/iam/meteor.json
cat /opt/cloud/aws/iam/meteor.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/meteor.json` contained a drifted/misconfigured value (`arn_legacy_cl050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
