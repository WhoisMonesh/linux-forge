```bash
grep -n 'LEGACY_DRIFT_CL117' /opt/cloud/aws/s3/orbit-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL117|expire-orbit|g' /opt/cloud/aws/s3/orbit-lifecycle.json
cat /opt/cloud/aws/s3/orbit-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/orbit-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
