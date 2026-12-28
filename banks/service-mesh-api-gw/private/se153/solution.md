```bash
grep -n 'LEGACY_DRIFT_SE153' /etc/envoy/clusters/dns.yaml
sed -i 's|LEGACY_DRIFT_SE153|name: dns_cluster|g' /etc/envoy/clusters/dns.yaml
cat /etc/envoy/clusters/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
