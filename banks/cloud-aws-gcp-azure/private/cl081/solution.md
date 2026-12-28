```bash
grep -n 'LEGACY_DRIFT_CL081' /opt/cloud/aws/s3/drift-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL081|expire-drift|g' /opt/cloud/aws/s3/drift-lifecycle.json
cat /opt/cloud/aws/s3/drift-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/drift-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
