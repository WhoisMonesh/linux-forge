```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-data.conf
ProxyPass /data http://127.0.0.1:9219/data
ProxyPassReverse /data http://127.0.0.1:9219/data
EOF
```
