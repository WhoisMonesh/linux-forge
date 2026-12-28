```bash
grep -n 'LEGACY_DRIFT_SE143' /etc/envoy/clusters/cert.yaml
sed -i 's|LEGACY_DRIFT_SE143|name: cert_cluster|g' /etc/envoy/clusters/cert.yaml
cat /etc/envoy/clusters/cert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
