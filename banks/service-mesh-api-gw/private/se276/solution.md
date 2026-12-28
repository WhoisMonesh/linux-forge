```bash
grep -n 'LEGACY_DRIFT_SE276' /etc/apisix/upstreams/db.yaml
sed -i 's|LEGACY_DRIFT_SE276|id: db-up|g' /etc/apisix/upstreams/db.yaml
cat /etc/apisix/upstreams/db.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
