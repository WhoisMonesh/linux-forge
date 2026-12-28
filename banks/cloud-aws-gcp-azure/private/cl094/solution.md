```bash
grep -n 'LEGACY_DRIFT_CL094' /opt/cloud/aws/s3/helix-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL094|expire-helix|g' /opt/cloud/aws/s3/helix-lifecycle.json
cat /opt/cloud/aws/s3/helix-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/helix-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
