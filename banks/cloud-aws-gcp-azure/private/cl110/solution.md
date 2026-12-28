```bash
grep -n 'LEGACY_DRIFT_CL110' /opt/cloud/aws/s3/meteor-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL110|expire-meteor|g' /opt/cloud/aws/s3/meteor-lifecycle.json
cat /opt/cloud/aws/s3/meteor-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/meteor-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
