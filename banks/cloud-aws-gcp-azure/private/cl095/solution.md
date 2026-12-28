```bash
grep -n 'LEGACY_DRIFT_CL095' /opt/cloud/aws/s3/horizon-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL095|expire-horizon|g' /opt/cloud/aws/s3/horizon-lifecycle.json
cat /opt/cloud/aws/s3/horizon-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/horizon-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
