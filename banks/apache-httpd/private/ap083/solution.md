```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-email.conf
ProxyPass /email http://127.0.0.1:9222/email
ProxyPassReverse /email http://127.0.0.1:9222/email
EOF
```
