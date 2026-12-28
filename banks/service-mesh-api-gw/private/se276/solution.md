```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/db.yaml
id: db-up
type: roundrobin
nodes:
  "127.0.0.1:8727": 1
EOF
```
