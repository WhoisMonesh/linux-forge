```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/file.yaml
id: file-up
type: roundrobin
nodes:
  "127.0.0.1:8735": 1
EOF
```
