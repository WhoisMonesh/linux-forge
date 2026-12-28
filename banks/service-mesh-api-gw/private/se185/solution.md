```bash
grep -n 'LEGACY_DRIFT_SE185' /etc/envoy/clusters/mesh.yaml
sed -i 's|LEGACY_DRIFT_SE185|name: mesh_cluster|g' /etc/envoy/clusters/mesh.yaml
cat /etc/envoy/clusters/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
