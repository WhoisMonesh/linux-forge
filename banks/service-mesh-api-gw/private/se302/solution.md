```bash
grep -n 'LEGACY_DRIFT_SE302' /etc/apisix/upstreams/inv.yaml
sed -i 's|LEGACY_DRIFT_SE302|id: inv-up|g' /etc/apisix/upstreams/inv.yaml
cat /etc/apisix/upstreams/inv.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
