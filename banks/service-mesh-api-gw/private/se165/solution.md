```bash
grep -n 'LEGACY_DRIFT_SE165' /etc/envoy/clusters/fw.yaml
sed -i 's|LEGACY_DRIFT_SE165|name: fw_cluster|g' /etc/envoy/clusters/fw.yaml
cat /etc/envoy/clusters/fw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
