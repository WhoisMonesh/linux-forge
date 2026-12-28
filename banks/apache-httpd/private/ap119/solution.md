```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-orders.conf
ProxyPass /orders http://127.0.0.1:9258/orders
ProxyPassReverse /orders http://127.0.0.1:9258/orders
EOF
```
