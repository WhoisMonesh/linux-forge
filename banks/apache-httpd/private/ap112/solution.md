```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-maps.conf
ProxyPass /maps http://127.0.0.1:9251/maps
ProxyPassReverse /maps http://127.0.0.1:9251/maps
EOF
```
