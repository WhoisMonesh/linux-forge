```bash
grep -n 'arn_legacy_cl014' /opt/cloud/aws/iam/cedar.json
sed -i 's|arn_legacy_cl014|arn:aws:s3:::cedar-bucket/*|g' /opt/cloud/aws/iam/cedar.json
cat /opt/cloud/aws/iam/cedar.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/cedar.json` contained a drifted/misconfigured value (`arn_legacy_cl014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
