```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/gw.yaml
sed -i 's|deprecated_mesh_val|name: gw_cluster|g' /etc/envoy/clusters/gw.yaml
cat /etc/envoy/clusters/gw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/gw.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
