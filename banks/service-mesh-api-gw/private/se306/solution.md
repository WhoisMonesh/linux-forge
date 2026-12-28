```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/log.yaml
id: log-up
type: roundrobin
nodes:
  "127.0.0.1:8757": 1
EOF
```
