```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/arch.yaml
id: arch-up
type: roundrobin
nodes:
  "127.0.0.1:8705": 1
EOF
```
