```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/hr.yaml
sed -i 's|mtls_mode_disabled|name: hr_cluster|g' /etc/envoy/clusters/hr.yaml
cat /etc/envoy/clusters/hr.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/hr.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
