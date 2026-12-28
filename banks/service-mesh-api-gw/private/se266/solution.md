```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cdn.yaml
id: cdn-up
type: roundrobin
nodes:
  "127.0.0.1:8717": 1
EOF
```
