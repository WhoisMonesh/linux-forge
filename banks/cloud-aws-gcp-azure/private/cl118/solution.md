```bash
grep -n 'LEGACY_DRIFT_CL118' /opt/cloud/aws/s3/origin-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL118|expire-origin|g' /opt/cloud/aws/s3/origin-lifecycle.json
cat /opt/cloud/aws/s3/origin-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/origin-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
