```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/fw.yaml
id: fw-up
type: roundrobin
nodes:
  "127.0.0.1:8740": 1
EOF
```
