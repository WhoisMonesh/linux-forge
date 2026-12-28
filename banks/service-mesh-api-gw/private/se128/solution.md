```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/api.yaml
name: api_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9303
EOF
```
