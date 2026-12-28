```bash
grep -n 'LEGACY_DRIFT_FI179' /opt/idp/keda/job.yaml
sed -i 's|LEGACY_DRIFT_FI179|name: job-scale|g' /opt/idp/keda/job.yaml
cat /opt/idp/keda/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
