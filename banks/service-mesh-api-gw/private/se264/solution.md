```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/calc.yaml
id: calc-up
type: roundrobin
nodes:
  "127.0.0.1:8715": 1
EOF
```
