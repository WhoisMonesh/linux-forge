```bash
grep -n 'LEGACY_DRIFT_CL068' /opt/cloud/aws/s3/omega-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL068|expire-omega|g' /opt/cloud/aws/s3/omega-lifecycle.json
cat /opt/cloud/aws/s3/omega-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/omega-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
