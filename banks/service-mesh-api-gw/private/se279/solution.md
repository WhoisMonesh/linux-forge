```bash
grep -n 'mtls_mode_disabled' /etc/apisix/upstreams/edge.yaml
sed -i 's|mtls_mode_disabled|id: edge-up|g' /etc/apisix/upstreams/edge.yaml
cat /etc/apisix/upstreams/edge.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/edge.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
