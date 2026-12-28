```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cli.yaml
id: cli-up
type: roundrobin
nodes:
  "127.0.0.1:8721": 1
EOF
```
