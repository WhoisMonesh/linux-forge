```bash
grep -n 'LEGACY_DRIFT_SE262' /etc/apisix/upstreams/bus.yaml
sed -i 's|LEGACY_DRIFT_SE262|id: bus-up|g' /etc/apisix/upstreams/bus.yaml
cat /etc/apisix/upstreams/bus.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
