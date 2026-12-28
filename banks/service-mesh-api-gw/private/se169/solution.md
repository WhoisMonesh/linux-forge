```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/grpc.yaml
name: grpc_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9344
EOF
```
