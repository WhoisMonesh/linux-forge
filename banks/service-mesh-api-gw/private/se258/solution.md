```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/batch.yaml
id: batch-up
type: roundrobin
nodes:
  "127.0.0.1:8709": 1
EOF
```
