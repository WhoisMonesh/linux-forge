```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-inventory.conf
ProxyPass /inventory http://127.0.0.1:9242/inventory
ProxyPassReverse /inventory http://127.0.0.1:9242/inventory
EOF
```
