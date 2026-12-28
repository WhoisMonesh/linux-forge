```bash
grep -n 'LEGACY_DRIFT_SE171' /etc/envoy/clusters/ha.yaml
sed -i 's|LEGACY_DRIFT_SE171|name: ha_cluster|g' /etc/envoy/clusters/ha.yaml
cat /etc/envoy/clusters/ha.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
