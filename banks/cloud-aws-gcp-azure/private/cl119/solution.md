```bash
grep -n 'LEGACY_DRIFT_CL119' /opt/cloud/aws/s3/oxide-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL119|expire-oxide|g' /opt/cloud/aws/s3/oxide-lifecycle.json
cat /opt/cloud/aws/s3/oxide-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/oxide-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
