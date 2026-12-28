```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/map.yaml
name: map_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9359
EOF
```
