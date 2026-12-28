```bash
grep -n 'LEGACY_DRIFT_CL101' /opt/cloud/aws/s3/lantern-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL101|expire-lantern|g' /opt/cloud/aws/s3/lantern-lifecycle.json
cat /opt/cloud/aws/s3/lantern-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/lantern-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
