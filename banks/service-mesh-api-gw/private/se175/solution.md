```bash
grep -n 'LEGACY_DRIFT_SE175' /etc/envoy/clusters/idx.yaml
sed -i 's|LEGACY_DRIFT_SE175|name: idx_cluster|g' /etc/envoy/clusters/idx.yaml
cat /etc/envoy/clusters/idx.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
