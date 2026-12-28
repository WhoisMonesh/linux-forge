```bash
grep -n 'LEGACY_DRIFT_CL067' /opt/cloud/aws/s3/theta-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL067|expire-theta|g' /opt/cloud/aws/s3/theta-lifecycle.json
cat /opt/cloud/aws/s3/theta-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/theta-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
