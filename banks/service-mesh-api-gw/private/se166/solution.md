```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/geo.yaml
name: geo_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9341
EOF
```
