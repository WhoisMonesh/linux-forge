```bash
grep -n 'LEGACY_DRIFT_SE274' /etc/apisix/upstreams/cron.yaml
sed -i 's|LEGACY_DRIFT_SE274|id: cron-up|g' /etc/apisix/upstreams/cron.yaml
cat /etc/apisix/upstreams/cron.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
