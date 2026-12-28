```bash
grep -n 'LEGACY_DRIFT_CL087' /opt/cloud/aws/s3/flare-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL087|expire-flare|g' /opt/cloud/aws/s3/flare-lifecycle.json
cat /opt/cloud/aws/s3/flare-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/flare-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
