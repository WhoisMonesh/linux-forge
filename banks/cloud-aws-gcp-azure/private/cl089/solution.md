```bash
grep -n 'LEGACY_DRIFT_CL089' /opt/cloud/aws/s3/frost-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL089|expire-frost|g' /opt/cloud/aws/s3/frost-lifecycle.json
cat /opt/cloud/aws/s3/frost-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/frost-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
