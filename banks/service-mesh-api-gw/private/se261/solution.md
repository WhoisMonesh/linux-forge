```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/boot.yaml
id: boot-up
type: roundrobin
nodes:
  "127.0.0.1:8712": 1
EOF
```
