```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/inv.yaml
name: inv_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9353
EOF
```
