```bash
grep -n 'LEGACY_DRIFT_CL103' /opt/cloud/aws/s3/legacy-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL103|expire-legacy|g' /opt/cloud/aws/s3/legacy-lifecycle.json
cat /opt/cloud/aws/s3/legacy-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/legacy-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
