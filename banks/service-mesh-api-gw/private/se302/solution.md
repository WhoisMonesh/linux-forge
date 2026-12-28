```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/inv.yaml
id: inv-up
type: roundrobin
nodes:
  "127.0.0.1:8753": 1
EOF
```
