```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cms.conf
ProxyPass /cms http://127.0.0.1:9215/cms
ProxyPassReverse /cms http://127.0.0.1:9215/cms
EOF
```
