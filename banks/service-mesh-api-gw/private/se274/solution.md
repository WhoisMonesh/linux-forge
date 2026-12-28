```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cron.yaml
id: cron-up
type: roundrobin
nodes:
  "127.0.0.1:8725": 1
EOF
```
