```bash
grep -n 'LEGACY_DRIFT_SE170' /etc/envoy/clusters/gw.yaml
sed -i 's|LEGACY_DRIFT_SE170|name: gw_cluster|g' /etc/envoy/clusters/gw.yaml
cat /etc/envoy/clusters/gw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
