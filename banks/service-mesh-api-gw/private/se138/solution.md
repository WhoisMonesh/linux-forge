```bash
grep -n 'LEGACY_DRIFT_SE138' /etc/envoy/clusters/bus.yaml
sed -i 's|LEGACY_DRIFT_SE138|name: bus_cluster|g' /etc/envoy/clusters/bus.yaml
cat /etc/envoy/clusters/bus.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
