```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/alert.yaml
id: alert-up
type: roundrobin
nodes:
  "127.0.0.1:8702": 1
EOF
```
