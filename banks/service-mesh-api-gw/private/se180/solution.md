```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/key.yaml
name: key_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9355
EOF
```
