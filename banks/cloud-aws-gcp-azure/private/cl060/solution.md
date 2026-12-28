```bash
grep -n 'arn_legacy_cl060' /opt/cloud/aws/iam/peak.json
sed -i 's|arn_legacy_cl060|arn:aws:s3:::peak-bucket/*|g' /opt/cloud/aws/iam/peak.json
cat /opt/cloud/aws/iam/peak.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/peak.json` contained a drifted/misconfigured value (`arn_legacy_cl060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
