```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/etl.yaml
id: etl-up
type: roundrobin
nodes:
  "127.0.0.1:8731": 1
EOF
```
