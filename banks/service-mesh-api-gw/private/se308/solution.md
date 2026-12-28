```bash
grep -n 'LEGACY_DRIFT_SE308' /etc/apisix/upstreams/map.yaml
sed -i 's|LEGACY_DRIFT_SE308|id: map-up|g' /etc/apisix/upstreams/map.yaml
cat /etc/apisix/upstreams/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
