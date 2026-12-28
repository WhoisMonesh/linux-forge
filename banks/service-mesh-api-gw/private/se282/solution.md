```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/exp.yaml
id: exp-up
type: roundrobin
nodes:
  "127.0.0.1:8733": 1
EOF
```
