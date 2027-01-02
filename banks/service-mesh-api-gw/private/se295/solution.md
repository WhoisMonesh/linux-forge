```bash
grep -n 'mtls_mode_disabled' /etc/apisix/upstreams/ha.yaml
sed -i 's|mtls_mode_disabled|id: ha-up|g' /etc/apisix/upstreams/ha.yaml
cat /etc/apisix/upstreams/ha.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/ha.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
