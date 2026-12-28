```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/app.yaml
name: app_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9304
EOF
```
