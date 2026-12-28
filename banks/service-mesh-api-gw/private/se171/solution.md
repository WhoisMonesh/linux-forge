```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ha.yaml
name: ha_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9346
EOF
```
