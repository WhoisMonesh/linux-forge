```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/grpc.yaml
id: grpc-up
type: roundrobin
nodes:
  "127.0.0.1:8744": 1
EOF
```
