```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/acct.yaml
id: acct-up
type: roundrobin
nodes:
  "127.0.0.1:8700": 1
EOF
```
