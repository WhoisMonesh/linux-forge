```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/file.yaml
name: file_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9335
EOF
```
