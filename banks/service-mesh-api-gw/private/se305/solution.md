```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/kiosk.yaml
id: kiosk-up
type: roundrobin
nodes:
  "127.0.0.1:8756": 1
EOF
```
