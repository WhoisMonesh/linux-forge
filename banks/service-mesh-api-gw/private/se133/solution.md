```bash
grep -n 'LEGACY_DRIFT_SE133' /etc/envoy/clusters/bak.yaml
sed -i 's|LEGACY_DRIFT_SE133|name: bak_cluster|g' /etc/envoy/clusters/bak.yaml
cat /etc/envoy/clusters/bak.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
