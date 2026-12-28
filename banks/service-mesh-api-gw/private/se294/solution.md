```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/gw.yaml
id: gw-up
type: roundrobin
nodes:
  "127.0.0.1:8745": 1
EOF
```
