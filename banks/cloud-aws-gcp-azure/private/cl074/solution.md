```bash
grep -n 'LEGACY_DRIFT_CL074' /opt/cloud/aws/s3/cedar-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL074|expire-cedar|g' /opt/cloud/aws/s3/cedar-lifecycle.json
cat /opt/cloud/aws/s3/cedar-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/cedar-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
