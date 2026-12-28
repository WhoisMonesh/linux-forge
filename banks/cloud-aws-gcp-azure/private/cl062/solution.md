```bash
grep -n 'LEGACY_DRIFT_CL062' /opt/cloud/aws/s3/beta-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL062|expire-beta|g' /opt/cloud/aws/s3/beta-lifecycle.json
cat /opt/cloud/aws/s3/beta-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/beta-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
