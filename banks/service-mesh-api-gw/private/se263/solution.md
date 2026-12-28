```bash
grep -n 'LEGACY_DRIFT_SE263' /etc/apisix/upstreams/cache.yaml
sed -i 's|LEGACY_DRIFT_SE263|id: cache-up|g' /etc/apisix/upstreams/cache.yaml
cat /etc/apisix/upstreams/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
