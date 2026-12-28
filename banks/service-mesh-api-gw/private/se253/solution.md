```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/app.yaml
id: app-up
type: roundrobin
nodes:
  "127.0.0.1:8704": 1
EOF
```
