```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/form.yaml
id: form-up
type: roundrobin
nodes:
  "127.0.0.1:8739": 1
EOF
```
