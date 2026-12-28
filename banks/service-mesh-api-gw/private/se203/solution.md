```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cart.yaml
_format_version: "3.0"
services:
  - name: cart-svc
    url: http://127.0.0.1:8616
EOF
```
