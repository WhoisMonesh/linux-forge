```bash
grep -n 'LEGACY_DRIFT_SE295' /etc/apisix/upstreams/ha.yaml
sed -i 's|LEGACY_DRIFT_SE295|id: ha-up|g' /etc/apisix/upstreams/ha.yaml
cat /etc/apisix/upstreams/ha.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
