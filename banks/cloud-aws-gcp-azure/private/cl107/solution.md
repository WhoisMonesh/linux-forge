```bash
grep -n 'LEGACY_DRIFT_CL107' /opt/cloud/aws/s3/meadow-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL107|expire-meadow|g' /opt/cloud/aws/s3/meadow-lifecycle.json
cat /opt/cloud/aws/s3/meadow-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/meadow-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
