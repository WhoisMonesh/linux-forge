```bash
grep -n 'arn_legacy_cl018' /opt/cloud/aws/iam/comet.json
sed -i 's|arn_legacy_cl018|arn:aws:s3:::comet-bucket/*|g' /opt/cloud/aws/iam/comet.json
cat /opt/cloud/aws/iam/comet.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/comet.json` contained a drifted/misconfigured value (`arn_legacy_cl018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
