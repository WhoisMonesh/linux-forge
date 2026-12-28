```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-media.conf
ProxyPass /media http://127.0.0.1:9252/media
ProxyPassReverse /media http://127.0.0.1:9252/media
EOF
```
