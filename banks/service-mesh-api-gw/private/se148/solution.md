```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/core.yaml
name: core_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9323
EOF
```
