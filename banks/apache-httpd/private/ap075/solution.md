```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-checkout.conf
ProxyPass /checkout http://127.0.0.1:9214/checkout
ProxyPassReverse /checkout http://127.0.0.1:9214/checkout
EOF
```
