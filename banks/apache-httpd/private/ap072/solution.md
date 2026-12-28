```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-catalog.conf
ProxyPass /catalog http://127.0.0.1:9211/catalog
ProxyPassReverse /catalog http://127.0.0.1:9211/catalog
EOF
```
