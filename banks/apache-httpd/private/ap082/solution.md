```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-downloads.conf
ProxyPass /downloads http://127.0.0.1:9221/downloads
ProxyPassReverse /downloads http://127.0.0.1:9221/downloads
EOF
```
