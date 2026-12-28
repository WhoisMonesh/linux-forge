```bash
grep -n 'LEGACY_DRIFT_SE155' /etc/envoy/clusters/edge.yaml
sed -i 's|LEGACY_DRIFT_SE155|name: edge_cluster|g' /etc/envoy/clusters/edge.yaml
cat /etc/envoy/clusters/edge.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
