```bash
grep -n 'LEGACY_DRIFT_CL073' /opt/cloud/aws/s3/carbon-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL073|expire-carbon|g' /opt/cloud/aws/s3/carbon-lifecycle.json
cat /opt/cloud/aws/s3/carbon-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/carbon-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
