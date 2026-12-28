```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/auth.yaml
name: auth_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9306
EOF
```
