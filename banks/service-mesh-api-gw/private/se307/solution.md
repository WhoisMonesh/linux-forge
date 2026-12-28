```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/mail.yaml
id: mail-up
type: roundrobin
nodes:
  "127.0.0.1:8758": 1
EOF
```
