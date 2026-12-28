```bash
grep -n 'LEGACY_DRIFT_CL084' /opt/cloud/aws/s3/ember-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL084|expire-ember|g' /opt/cloud/aws/s3/ember-lifecycle.json
cat /opt/cloud/aws/s3/ember-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/ember-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
