```bash
grep -n 'LEGACY_DRIFT_SE255' /etc/apisix/upstreams/auth.yaml
sed -i 's|LEGACY_DRIFT_SE255|id: auth-up|g' /etc/apisix/upstreams/auth.yaml
cat /etc/apisix/upstreams/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
