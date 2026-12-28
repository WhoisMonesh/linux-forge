```bash
grep -n 'LEGACY_DRIFT_CL066' /opt/cloud/aws/s3/zeta-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL066|expire-zeta|g' /opt/cloud/aws/s3/zeta-lifecycle.json
cat /opt/cloud/aws/s3/zeta-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/zeta-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
