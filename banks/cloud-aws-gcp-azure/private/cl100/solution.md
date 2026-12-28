```bash
grep -n 'LEGACY_DRIFT_CL100' /opt/cloud/aws/s3/kite-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL100|expire-kite|g' /opt/cloud/aws/s3/kite-lifecycle.json
cat /opt/cloud/aws/s3/kite-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/kite-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
