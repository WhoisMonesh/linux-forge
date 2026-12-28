```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cms.yaml
id: cms-up
type: roundrobin
nodes:
  "127.0.0.1:8722": 1
EOF
```
