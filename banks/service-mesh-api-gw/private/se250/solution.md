```bash
grep -n 'LEGACY_DRIFT_SE250' /etc/apisix/upstreams/adm.yaml
sed -i 's|LEGACY_DRIFT_SE250|id: adm-up|g' /etc/apisix/upstreams/adm.yaml
cat /etc/apisix/upstreams/adm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
