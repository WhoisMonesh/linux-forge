```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cart.conf
ProxyPass /cart http://127.0.0.1:9210/cart
ProxyPassReverse /cart http://127.0.0.1:9210/cart
EOF
```
