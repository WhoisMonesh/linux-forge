```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/boot.yaml
name: boot_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9312
EOF
```
