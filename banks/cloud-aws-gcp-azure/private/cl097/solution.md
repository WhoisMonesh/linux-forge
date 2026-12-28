```bash
grep -n 'LEGACY_DRIFT_CL097' /opt/cloud/aws/s3/jade-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL097|expire-jade|g' /opt/cloud/aws/s3/jade-lifecycle.json
cat /opt/cloud/aws/s3/jade-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/jade-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
