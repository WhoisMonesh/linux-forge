```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/git.yaml
id: git-up
type: roundrobin
nodes:
  "127.0.0.1:8742": 1
EOF
```
