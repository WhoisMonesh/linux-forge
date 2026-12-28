```bash
grep -n 'LEGACY_DRIFT_CL072' /opt/cloud/aws/s3/bridge-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL072|expire-bridge|g' /opt/cloud/aws/s3/bridge-lifecycle.json
cat /opt/cloud/aws/s3/bridge-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/bridge-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
