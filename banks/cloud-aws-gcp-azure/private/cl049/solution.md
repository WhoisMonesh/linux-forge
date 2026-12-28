```bash
grep -n 'arn_legacy_cl049' /opt/cloud/aws/iam/mesh.json
sed -i 's|arn_legacy_cl049|arn:aws:s3:::mesh-bucket/*|g' /opt/cloud/aws/iam/mesh.json
cat /opt/cloud/aws/iam/mesh.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/mesh.json` contained a drifted/misconfigured value (`arn_legacy_cl049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
