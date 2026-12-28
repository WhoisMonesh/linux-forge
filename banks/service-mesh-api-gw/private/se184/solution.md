```bash
grep -n 'LEGACY_DRIFT_SE184' /etc/envoy/clusters/map.yaml
sed -i 's|LEGACY_DRIFT_SE184|name: map_cluster|g' /etc/envoy/clusters/map.yaml
cat /etc/envoy/clusters/map.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
