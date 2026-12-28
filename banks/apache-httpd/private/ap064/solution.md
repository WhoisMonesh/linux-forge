```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-api.conf
ProxyPass /api http://127.0.0.1:9203/api
ProxyPassReverse /api http://127.0.0.1:9203/api
EOF
```
