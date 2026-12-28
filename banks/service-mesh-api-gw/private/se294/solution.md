```bash
grep -n 'LEGACY_DRIFT_SE294' /etc/apisix/upstreams/gw.yaml
sed -i 's|LEGACY_DRIFT_SE294|id: gw-up|g' /etc/apisix/upstreams/gw.yaml
cat /etc/apisix/upstreams/gw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
