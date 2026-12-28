```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ci.yaml
id: ci-up
type: roundrobin
nodes:
  "127.0.0.1:8720": 1
EOF
```
