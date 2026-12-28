```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cache.yaml
name: cache_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9314
EOF
```
