```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/arch.yaml
sed -i 's|deprecated_mesh_val|name: arch_cluster|g' /etc/envoy/clusters/arch.yaml
cat /etc/envoy/clusters/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/arch.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
