```bash
grep -n 'LEGACY_DRIFT_CL116' /opt/cloud/aws/s3/onyx-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL116|expire-onyx|g' /opt/cloud/aws/s3/onyx-lifecycle.json
cat /opt/cloud/aws/s3/onyx-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/onyx-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
