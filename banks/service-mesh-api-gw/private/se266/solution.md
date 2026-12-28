```bash
grep -n 'LEGACY_DRIFT_SE266' /etc/apisix/upstreams/cdn.yaml
sed -i 's|LEGACY_DRIFT_SE266|id: cdn-up|g' /etc/apisix/upstreams/cdn.yaml
cat /etc/apisix/upstreams/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
