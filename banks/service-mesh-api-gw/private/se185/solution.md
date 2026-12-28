```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/mesh.yaml
name: mesh_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9360
EOF
```
