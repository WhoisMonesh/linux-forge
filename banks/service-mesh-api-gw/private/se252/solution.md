```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/api.yaml
id: api-up
type: roundrobin
nodes:
  "127.0.0.1:8703": 1
EOF
```
