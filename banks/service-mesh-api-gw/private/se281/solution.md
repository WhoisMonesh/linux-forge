```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/evt.yaml
id: evt-up
type: roundrobin
nodes:
  "127.0.0.1:8732": 1
EOF
```
