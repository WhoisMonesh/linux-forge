```bash
grep -n 'LEGACY_DRIFT_CL099' /opt/cloud/aws/s3/kernel-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL099|expire-kernel|g' /opt/cloud/aws/s3/kernel-lifecycle.json
cat /opt/cloud/aws/s3/kernel-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/kernel-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
