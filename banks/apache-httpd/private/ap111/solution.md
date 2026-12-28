```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-mail.conf
ProxyPass /mail http://127.0.0.1:9250/mail
ProxyPassReverse /mail http://127.0.0.1:9250/mail
EOF
```
