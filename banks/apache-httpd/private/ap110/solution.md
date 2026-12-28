```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-loyalty.conf
ProxyPass /loyalty http://127.0.0.1:9249/loyalty
ProxyPassReverse /loyalty http://127.0.0.1:9249/loyalty
EOF
```
