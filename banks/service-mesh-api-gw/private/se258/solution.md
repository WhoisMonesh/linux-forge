```bash
grep -n 'LEGACY_DRIFT_SE258' /etc/apisix/upstreams/batch.yaml
sed -i 's|LEGACY_DRIFT_SE258|id: batch-up|g' /etc/apisix/upstreams/batch.yaml
cat /etc/apisix/upstreams/batch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
