```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-legal.conf
ProxyPass /legal http://127.0.0.1:9247/legal
ProxyPassReverse /legal http://127.0.0.1:9247/legal
EOF
```
