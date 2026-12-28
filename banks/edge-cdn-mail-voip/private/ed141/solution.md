```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cart.conf
acl allow_cart dstdomain .cart.internal
http_access allow allow_cart
EOF
```
