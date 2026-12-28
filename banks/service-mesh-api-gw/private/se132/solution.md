```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/auto.yaml
name: auto_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9307
EOF
```
