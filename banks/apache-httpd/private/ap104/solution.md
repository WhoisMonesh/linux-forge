```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-invoice.conf
ProxyPass /invoice http://127.0.0.1:9243/invoice
ProxyPassReverse /invoice http://127.0.0.1:9243/invoice
EOF
```
