```bash
grep -n 'arn_legacy_cl051' /opt/cloud/aws/iam/nexus.json
sed -i 's|arn_legacy_cl051|arn:aws:s3:::nexus-bucket/*|g' /opt/cloud/aws/iam/nexus.json
cat /opt/cloud/aws/iam/nexus.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/nexus.json` contained a drifted/misconfigured value (`arn_legacy_cl051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
