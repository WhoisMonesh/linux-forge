```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-finance.conf
ProxyPass /finance http://127.0.0.1:9228/finance
ProxyPassReverse /finance http://127.0.0.1:9228/finance
EOF
```
