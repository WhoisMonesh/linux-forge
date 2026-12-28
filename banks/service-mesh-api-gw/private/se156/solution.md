```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/etl.yaml
name: etl_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9331
EOF
```
