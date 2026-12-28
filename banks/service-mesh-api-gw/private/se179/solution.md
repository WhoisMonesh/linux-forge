```bash
grep -n 'LEGACY_DRIFT_SE179' /etc/envoy/clusters/job.yaml
sed -i 's|LEGACY_DRIFT_SE179|name: job_cluster|g' /etc/envoy/clusters/job.yaml
cat /etc/envoy/clusters/job.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
