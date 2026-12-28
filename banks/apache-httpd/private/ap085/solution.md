```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-events.conf
ProxyPass /events http://127.0.0.1:9224/events
ProxyPassReverse /events http://127.0.0.1:9224/events
EOF
```
