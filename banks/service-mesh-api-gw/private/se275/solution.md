```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/data.yaml
id: data-up
type: roundrobin
nodes:
  "127.0.0.1:8726": 1
EOF
```
