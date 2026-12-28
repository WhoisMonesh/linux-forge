```bash
grep -n 'LEGACY_DRIFT_SE303' /etc/apisix/upstreams/job.yaml
sed -i 's|LEGACY_DRIFT_SE303|id: job-up|g' /etc/apisix/upstreams/job.yaml
cat /etc/apisix/upstreams/job.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
