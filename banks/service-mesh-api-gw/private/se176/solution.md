```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/img.yaml
name: img_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9351
EOF
```
