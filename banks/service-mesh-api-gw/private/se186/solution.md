```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/meta.yaml
name: meta_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9361
EOF
```
