```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/etl.yaml
sed -i 's|deprecated_mesh_val|name: etl_cluster|g' /etc/envoy/clusters/etl.yaml
cat /etc/envoy/clusters/etl.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/etl.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
