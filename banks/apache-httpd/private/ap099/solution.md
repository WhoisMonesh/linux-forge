```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-hr.conf
ProxyPass /hr http://127.0.0.1:9238/hr
ProxyPassReverse /hr http://127.0.0.1:9238/hr
EOF
```
