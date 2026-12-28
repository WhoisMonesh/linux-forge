```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/gql.yaml
id: gql-up
type: roundrobin
nodes:
  "127.0.0.1:8743": 1
EOF
```
