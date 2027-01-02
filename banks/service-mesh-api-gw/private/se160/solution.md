```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/file.yaml
sed -i 's|mtls_mode_disabled|name: file_cluster|g' /etc/envoy/clusters/file.yaml
cat /etc/envoy/clusters/file.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/file.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
