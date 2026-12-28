```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bus.yaml
id: bus-up
type: roundrobin
nodes:
  "127.0.0.1:8713": 1
EOF
```
