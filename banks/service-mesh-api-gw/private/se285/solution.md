```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/fin.yaml
id: fin-up
type: roundrobin
nodes:
  "127.0.0.1:8736": 1
EOF
```
