```bash
grep -n 'LEGACY_DRIFT_CL070' /opt/cloud/aws/s3/atlas-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL070|expire-atlas|g' /opt/cloud/aws/s3/atlas-lifecycle.json
cat /opt/cloud/aws/s3/atlas-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/atlas-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
