```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-booking.conf
ProxyPass /booking http://127.0.0.1:9209/booking
ProxyPassReverse /booking http://127.0.0.1:9209/booking
EOF
```
