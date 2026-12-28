```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/iam.yaml
id: iam-up
type: roundrobin
nodes:
  "127.0.0.1:8749": 1
EOF
```
