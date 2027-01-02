```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/form.yaml
sed -i 's|mtls_mode_disabled|name: form_cluster|g' /etc/envoy/clusters/form.yaml
cat /etc/envoy/clusters/form.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/form.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
