```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-export.conf
ProxyPass /export http://127.0.0.1:9225/export
ProxyPassReverse /export http://127.0.0.1:9225/export
EOF
```
