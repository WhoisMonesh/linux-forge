```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/dns.yaml
sed -i 's|mtls_mode_disabled|name: dns_cluster|g' /etc/envoy/clusters/dns.yaml
cat /etc/envoy/clusters/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/dns.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
