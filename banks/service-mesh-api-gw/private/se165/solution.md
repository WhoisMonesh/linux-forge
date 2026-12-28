```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/fw.yaml
name: fw_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9340
EOF
```
