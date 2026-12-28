```bash
grep -n 'LEGACY_DRIFT_CL108' /opt/cloud/aws/s3/mercury-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL108|expire-mercury|g' /opt/cloud/aws/s3/mercury-lifecycle.json
cat /opt/cloud/aws/s3/mercury-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/mercury-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
