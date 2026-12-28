```bash
grep -n 'LEGACY_DRIFT_CL104' /opt/cloud/aws/s3/lens-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL104|expire-lens|g' /opt/cloud/aws/s3/lens-lifecycle.json
cat /opt/cloud/aws/s3/lens-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/lens-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
