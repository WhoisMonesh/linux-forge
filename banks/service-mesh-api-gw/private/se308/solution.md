```bash
grep -n 'mtls_mode_disabled' /etc/apisix/upstreams/map.yaml
sed -i 's|mtls_mode_disabled|id: map-up|g' /etc/apisix/upstreams/map.yaml
cat /etc/apisix/upstreams/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/map.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
