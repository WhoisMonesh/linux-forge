```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/hook.yaml
name: hook_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9347
EOF
```
