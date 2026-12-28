```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/edge.yaml
name: edge_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9330
EOF
```
