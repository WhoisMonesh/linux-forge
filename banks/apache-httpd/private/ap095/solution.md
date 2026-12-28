```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-geo.conf
ProxyPass /geo http://127.0.0.1:9234/geo
ProxyPassReverse /geo http://127.0.0.1:9234/geo
EOF
```
