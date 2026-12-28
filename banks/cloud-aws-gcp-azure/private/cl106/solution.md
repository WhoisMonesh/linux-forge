```bash
grep -n 'LEGACY_DRIFT_CL106' /opt/cloud/aws/s3/matrix-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL106|expire-matrix|g' /opt/cloud/aws/s3/matrix-lifecycle.json
cat /opt/cloud/aws/s3/matrix-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/matrix-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
