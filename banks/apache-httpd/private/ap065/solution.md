```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-assets.conf
ProxyPass /assets http://127.0.0.1:9204/assets
ProxyPassReverse /assets http://127.0.0.1:9204/assets
EOF
```
