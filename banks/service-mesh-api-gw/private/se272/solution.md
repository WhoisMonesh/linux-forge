```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/core.yaml
id: core-up
type: roundrobin
nodes:
  "127.0.0.1:8723": 1
EOF
```
