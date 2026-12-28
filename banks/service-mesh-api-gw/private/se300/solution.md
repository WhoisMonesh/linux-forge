```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/img.yaml
id: img-up
type: roundrobin
nodes:
  "127.0.0.1:8751": 1
EOF
```
