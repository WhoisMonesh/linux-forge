```bash
grep -n 'LEGACY_DRIFT_CL113' /opt/cloud/aws/s3/node-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL113|expire-node|g' /opt/cloud/aws/s3/node-lifecycle.json
cat /opt/cloud/aws/s3/node-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/node-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
