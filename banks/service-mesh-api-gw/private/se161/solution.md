```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/fin.yaml
name: fin_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9336
EOF
```
