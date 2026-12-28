```bash
grep -n 'arn_legacy_cl023' /opt/cloud/aws/iam/edge.json
sed -i 's|arn_legacy_cl023|arn:aws:s3:::edge-bucket/*|g' /opt/cloud/aws/iam/edge.json
cat /opt/cloud/aws/iam/edge.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/edge.json` contained a drifted/misconfigured value (`arn_legacy_cl023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
