```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/edge.yaml
id: edge-up
type: roundrobin
nodes:
  "127.0.0.1:8730": 1
EOF
```
