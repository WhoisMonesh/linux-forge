```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/arch.yaml
sed -i 's|mtls_mode_disabled|name: arch_cluster|g' /etc/envoy/clusters/arch.yaml
cat /etc/envoy/clusters/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/arch.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
