```bash
grep -n 'LEGACY_DRIFT_CL098' /opt/cloud/aws/s3/jet-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL098|expire-jet|g' /opt/cloud/aws/s3/jet-lifecycle.json
cat /opt/cloud/aws/s3/jet-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/jet-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
