```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/auth.yaml
id: auth-up
type: roundrobin
nodes:
  "127.0.0.1:8706": 1
EOF
```
