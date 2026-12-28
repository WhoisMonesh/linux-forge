```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/hr.yaml
id: hr-up
type: roundrobin
nodes:
  "127.0.0.1:8748": 1
EOF
```
