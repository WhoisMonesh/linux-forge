```bash
grep -n 'LEGACY_DRIFT_CL090' /opt/cloud/aws/s3/fusion-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL090|expire-fusion|g' /opt/cloud/aws/s3/fusion-lifecycle.json
cat /opt/cloud/aws/s3/fusion-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/fusion-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
