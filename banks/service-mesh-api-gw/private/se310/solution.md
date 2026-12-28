```bash
grep -n 'LEGACY_DRIFT_SE310' /etc/apisix/upstreams/meta.yaml
sed -i 's|LEGACY_DRIFT_SE310|id: meta-up|g' /etc/apisix/upstreams/meta.yaml
cat /etc/apisix/upstreams/meta.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
