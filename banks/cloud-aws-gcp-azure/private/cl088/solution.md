```bash
grep -n 'LEGACY_DRIFT_CL088' /opt/cloud/aws/s3/forge-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL088|expire-forge|g' /opt/cloud/aws/s3/forge-lifecycle.json
cat /opt/cloud/aws/s3/forge-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/forge-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
