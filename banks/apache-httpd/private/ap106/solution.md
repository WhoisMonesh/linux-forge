```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-kiosk.conf
ProxyPass /kiosk http://127.0.0.1:9245/kiosk
ProxyPassReverse /kiosk http://127.0.0.1:9245/kiosk
EOF
```
