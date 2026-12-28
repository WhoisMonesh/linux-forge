```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/idx.yaml
id: idx-up
type: roundrobin
nodes:
  "127.0.0.1:8750": 1
EOF
```
