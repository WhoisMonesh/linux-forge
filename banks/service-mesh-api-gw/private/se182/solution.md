```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/log.yaml
sed -i 's|mtls_mode_disabled|name: log_cluster|g' /etc/envoy/clusters/log.yaml
cat /etc/envoy/clusters/log.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/log.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
