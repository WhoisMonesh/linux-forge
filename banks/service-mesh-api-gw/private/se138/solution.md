```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/bus.yaml
name: bus_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9313
EOF
```
