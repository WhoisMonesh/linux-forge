```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/calc.yaml
sed -i 's|mtls_mode_disabled|name: calc_cluster|g' /etc/envoy/clusters/calc.yaml
cat /etc/envoy/clusters/calc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/calc.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
