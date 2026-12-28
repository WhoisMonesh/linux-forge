```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-accounts.conf
ProxyPass /accounts http://127.0.0.1:9200/accounts
ProxyPassReverse /accounts http://127.0.0.1:9200/accounts
EOF
```
