```bash
grep -n 'LEGACY_DRIFT_CL077' /opt/cloud/aws/s3/cobalt-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL077|expire-cobalt|g' /opt/cloud/aws/s3/cobalt-lifecycle.json
cat /opt/cloud/aws/s3/cobalt-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/cobalt-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
