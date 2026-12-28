```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cdn.yaml
name: cdn_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9317
EOF
```
