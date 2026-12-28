```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ha.yaml
id: ha-up
type: roundrobin
nodes:
  "127.0.0.1:8746": 1
EOF
```
