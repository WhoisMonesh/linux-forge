```bash
grep -n 'LEGACY_DRIFT_CL086' /opt/cloud/aws/s3/fiber-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL086|expire-fiber|g' /opt/cloud/aws/s3/fiber-lifecycle.json
cat /opt/cloud/aws/s3/fiber-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/fiber-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
