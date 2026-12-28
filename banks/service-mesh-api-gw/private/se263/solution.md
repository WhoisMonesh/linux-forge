```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cache.yaml
id: cache-up
type: roundrobin
nodes:
  "127.0.0.1:8714": 1
EOF
```
