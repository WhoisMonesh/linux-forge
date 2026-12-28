```bash
grep -n 'arn_legacy_cl042' /opt/cloud/aws/iam/lattice.json
sed -i 's|arn_legacy_cl042|arn:aws:s3:::lattice-bucket/*|g' /opt/cloud/aws/iam/lattice.json
cat /opt/cloud/aws/iam/lattice.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/lattice.json` contained a drifted/misconfigured value (`arn_legacy_cl042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
