```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-mobile.conf
ProxyPass /mobile http://127.0.0.1:9255/mobile
ProxyPassReverse /mobile http://127.0.0.1:9255/mobile
EOF
```
