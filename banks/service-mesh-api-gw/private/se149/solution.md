```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/crm.yaml
sed -i 's|deprecated_mesh_val|name: crm_cluster|g' /etc/envoy/clusters/crm.yaml
cat /etc/envoy/clusters/crm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/crm.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
