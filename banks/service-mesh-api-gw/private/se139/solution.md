```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/cache.yaml
sed -i 's|mtls_mode_disabled|name: cache_cluster|g' /etc/envoy/clusters/cache.yaml
cat /etc/envoy/clusters/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cache.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
