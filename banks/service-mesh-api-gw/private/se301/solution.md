```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ing.yaml
id: ing-up
type: roundrobin
nodes:
  "127.0.0.1:8752": 1
EOF
```
