```bash
grep -n 'LEGACY_DRIFT_CL065' /opt/cloud/aws/s3/epsilon-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL065|expire-epsilon|g' /opt/cloud/aws/s3/epsilon-lifecycle.json
cat /opt/cloud/aws/s3/epsilon-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/epsilon-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
