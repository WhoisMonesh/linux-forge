```bash
grep -n 'LEGACY_DRIFT_SE117' /opt/mesh/mtls/pa-job.yaml
sed -i 's|LEGACY_DRIFT_SE117|name: job-strict|g' /opt/mesh/mtls/pa-job.yaml
cat /opt/mesh/mtls/pa-job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
