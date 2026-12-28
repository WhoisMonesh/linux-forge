```bash
grep -n 'LEGACY_DRIFT_SE142' /etc/envoy/clusters/cdn.yaml
sed -i 's|LEGACY_DRIFT_SE142|name: cdn_cluster|g' /etc/envoy/clusters/cdn.yaml
cat /etc/envoy/clusters/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
