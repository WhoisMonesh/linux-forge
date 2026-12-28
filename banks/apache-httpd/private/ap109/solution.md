```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-links.conf
ProxyPass /links http://127.0.0.1:9248/links
ProxyPassReverse /links http://127.0.0.1:9248/links
EOF
```
