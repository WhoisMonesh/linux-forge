```bash
grep -n 'LEGACY_DRIFT_SE161' /etc/envoy/clusters/fin.yaml
sed -i 's|LEGACY_DRIFT_SE161|name: fin_cluster|g' /etc/envoy/clusters/fin.yaml
cat /etc/envoy/clusters/fin.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
