```bash
grep -n 'LEGACY_DRIFT_SE156' /etc/envoy/clusters/etl.yaml
sed -i 's|LEGACY_DRIFT_SE156|name: etl_cluster|g' /etc/envoy/clusters/etl.yaml
cat /etc/envoy/clusters/etl.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
