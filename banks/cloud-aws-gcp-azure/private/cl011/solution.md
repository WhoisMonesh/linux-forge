```bash
grep -n 'arn_legacy_cl011' /opt/cloud/aws/iam/beacon.json
sed -i 's|arn_legacy_cl011|arn:aws:s3:::beacon-bucket/*|g' /opt/cloud/aws/iam/beacon.json
cat /opt/cloud/aws/iam/beacon.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/beacon.json` contained a drifted/misconfigured value (`arn_legacy_cl011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
