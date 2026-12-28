```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-notify.conf
ProxyPass /notify http://127.0.0.1:9256/notify
ProxyPassReverse /notify http://127.0.0.1:9256/notify
EOF
```
