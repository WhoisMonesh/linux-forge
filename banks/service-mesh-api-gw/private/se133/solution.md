```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/bak.yaml
name: bak_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9308
EOF
```
