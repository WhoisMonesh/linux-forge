```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/data.yaml
name: data_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9326
EOF
```
