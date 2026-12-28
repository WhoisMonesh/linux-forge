```bash
grep -n 'LEGACY_DRIFT_CL085' /opt/cloud/aws/s3/falcon-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL085|expire-falcon|g' /opt/cloud/aws/s3/falcon-lifecycle.json
cat /opt/cloud/aws/s3/falcon-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/falcon-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
