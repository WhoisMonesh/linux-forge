```bash
grep -n 'LEGACY_DRIFT_SE285' /etc/apisix/upstreams/fin.yaml
sed -i 's|LEGACY_DRIFT_SE285|id: fin-up|g' /etc/apisix/upstreams/fin.yaml
cat /etc/apisix/upstreams/fin.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
