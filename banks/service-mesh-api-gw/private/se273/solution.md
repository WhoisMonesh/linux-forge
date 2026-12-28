```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/crm.yaml
id: crm-up
type: roundrobin
nodes:
  "127.0.0.1:8724": 1
EOF
```
