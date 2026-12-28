```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/chat.yaml
id: chat-up
type: roundrobin
nodes:
  "127.0.0.1:8719": 1
EOF
```
