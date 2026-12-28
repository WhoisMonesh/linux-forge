```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/mesh.yaml
id: mesh-up
type: roundrobin
nodes:
  "127.0.0.1:8760": 1
EOF
```
