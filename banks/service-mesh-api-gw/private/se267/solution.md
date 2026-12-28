```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cert.yaml
id: cert-up
type: roundrobin
nodes:
  "127.0.0.1:8718": 1
EOF
```
