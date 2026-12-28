```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/geo.yaml
id: geo-up
type: roundrobin
nodes:
  "127.0.0.1:8741": 1
EOF
```
