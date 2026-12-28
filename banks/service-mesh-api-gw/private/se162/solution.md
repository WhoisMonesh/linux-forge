```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/flag.yaml
name: flag_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9337
EOF
```
