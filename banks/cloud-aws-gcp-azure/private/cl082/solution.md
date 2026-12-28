```bash
grep -n 'LEGACY_DRIFT_CL082' /opt/cloud/aws/s3/echo-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL082|expire-echo|g' /opt/cloud/aws/s3/echo-lifecycle.json
cat /opt/cloud/aws/s3/echo-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/echo-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
