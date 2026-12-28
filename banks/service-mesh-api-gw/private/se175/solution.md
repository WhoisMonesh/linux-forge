```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/idx.yaml
name: idx_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9350
EOF
```
