```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/hook.yaml
id: hook-up
type: roundrobin
nodes:
  "127.0.0.1:8747": 1
EOF
```
