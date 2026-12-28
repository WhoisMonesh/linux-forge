```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-admin.conf
ProxyPass /admin http://127.0.0.1:9201/admin
ProxyPassReverse /admin http://127.0.0.1:9201/admin
EOF
```
