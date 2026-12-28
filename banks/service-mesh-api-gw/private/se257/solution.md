```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bak.yaml
id: bak-up
type: roundrobin
nodes:
  "127.0.0.1:8708": 1
EOF
```
