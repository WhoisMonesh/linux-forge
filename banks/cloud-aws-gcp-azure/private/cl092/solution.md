```bash
grep -n 'LEGACY_DRIFT_CL092' /opt/cloud/aws/s3/granite-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL092|expire-granite|g' /opt/cloud/aws/s3/granite-lifecycle.json
cat /opt/cloud/aws/s3/granite-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/granite-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
