```bash
grep -n 'LEGACY_DRIFT_SE290' /etc/apisix/upstreams/geo.yaml
sed -i 's|LEGACY_DRIFT_SE290|id: geo-up|g' /etc/apisix/upstreams/geo.yaml
cat /etc/apisix/upstreams/geo.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
