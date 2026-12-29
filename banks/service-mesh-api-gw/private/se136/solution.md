```bash
grep -n 'deprecated_mesh_val' /etc/envoy/clusters/blob.yaml
sed -i 's|deprecated_mesh_val|name: blob_cluster|g' /etc/envoy/clusters/blob.yaml
cat /etc/envoy/clusters/blob.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/blob.yaml` contained a drifted/misconfigured value (`deprecated_mesh_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
