```bash
grep -n 'LEGACY_DRIFT_SE304' /etc/apisix/upstreams/key.yaml
sed -i 's|LEGACY_DRIFT_SE304|id: key-up|g' /etc/apisix/upstreams/key.yaml
cat /etc/apisix/upstreams/key.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
