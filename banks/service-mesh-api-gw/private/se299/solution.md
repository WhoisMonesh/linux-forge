```bash
grep -n 'LEGACY_DRIFT_SE299' /etc/apisix/upstreams/idx.yaml
sed -i 's|LEGACY_DRIFT_SE299|id: idx-up|g' /etc/apisix/upstreams/idx.yaml
cat /etc/apisix/upstreams/idx.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
