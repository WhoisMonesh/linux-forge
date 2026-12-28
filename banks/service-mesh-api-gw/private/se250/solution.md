```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/adm.yaml
id: adm-up
type: roundrobin
nodes:
  "127.0.0.1:8701": 1
EOF
```
