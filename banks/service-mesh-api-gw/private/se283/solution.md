```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/fed.yaml
id: fed-up
type: roundrobin
nodes:
  "127.0.0.1:8734": 1
EOF
```
