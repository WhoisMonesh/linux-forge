```bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cart.yaml
id: cart-up
type: roundrobin
nodes:
  "127.0.0.1:8716": 1
EOF
```
