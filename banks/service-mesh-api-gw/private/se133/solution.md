```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/bak.yaml
sed -i 's|deprecated_mesh_val|name: bak_cluster|g' /etc/envoy/clusters/bak.yaml
cat /etc/envoy/clusters/bak.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/bak.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
