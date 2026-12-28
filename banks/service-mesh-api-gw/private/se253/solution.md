```bash
grep -n 'LEGACY_DRIFT_SE253' /etc/apisix/upstreams/app.yaml
sed -i 's|LEGACY_DRIFT_SE253|id: app-up|g' /etc/apisix/upstreams/app.yaml
cat /etc/apisix/upstreams/app.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
