```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/gw.yaml
name: gw_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9345
EOF
```
