```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/meta.yaml
id: meta-up
type: roundrobin
nodes:
  "127.0.0.1:8761": 1
EOF
```
