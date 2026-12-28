```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/log.yaml
name: log_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9357
EOF
```
