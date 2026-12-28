```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/key.yaml
id: key-up
type: roundrobin
nodes:
  "127.0.0.1:8755": 1
EOF
```
