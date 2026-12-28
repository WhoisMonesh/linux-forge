```bash
grep -n 'LEGACY_DRIFT_CL093' /opt/cloud/aws/s3/harbor-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL093|expire-harbor|g' /opt/cloud/aws/s3/harbor-lifecycle.json
cat /opt/cloud/aws/s3/harbor-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/harbor-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
