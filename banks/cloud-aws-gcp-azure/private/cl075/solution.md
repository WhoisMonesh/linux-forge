```bash
grep -n 'LEGACY_DRIFT_CL075' /opt/cloud/aws/s3/cipher-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL075|expire-cipher|g' /opt/cloud/aws/s3/cipher-lifecycle.json
cat /opt/cloud/aws/s3/cipher-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/cipher-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
