```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/dns.yaml
id: dns-up
type: roundrobin
nodes:
  "127.0.0.1:8728": 1
EOF
```
