```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/exp.yaml
sed -i 's|mtls_mode_disabled|name: exp_cluster|g' /etc/envoy/clusters/exp.yaml
cat /etc/envoy/clusters/exp.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/exp.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
