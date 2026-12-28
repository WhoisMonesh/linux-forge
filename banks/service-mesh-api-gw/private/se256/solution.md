```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/auto.yaml
id: auto-up
type: roundrobin
nodes:
  "127.0.0.1:8707": 1
EOF
```
