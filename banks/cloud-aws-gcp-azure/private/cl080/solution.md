```bash
grep -n 'LEGACY_DRIFT_CL080' /opt/cloud/aws/s3/crown-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL080|expire-crown|g' /opt/cloud/aws/s3/crown-lifecycle.json
cat /opt/cloud/aws/s3/crown-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/crown-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
