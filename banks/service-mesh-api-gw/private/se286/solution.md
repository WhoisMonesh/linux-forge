```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/flag.yaml
id: flag-up
type: roundrobin
nodes:
  "127.0.0.1:8737": 1
EOF
```
