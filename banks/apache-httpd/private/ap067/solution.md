```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-auth.conf
ProxyPass /auth http://127.0.0.1:9206/auth
ProxyPassReverse /auth http://127.0.0.1:9206/auth
EOF
```
