```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bill.yaml
id: bill-up
type: roundrobin
nodes:
  "127.0.0.1:8710": 1
EOF
```
