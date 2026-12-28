```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/chat.yaml
name: chat_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9319
EOF
```
