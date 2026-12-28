```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/flow.yaml
id: flow-up
type: roundrobin
nodes:
  "127.0.0.1:8738": 1
EOF
```
