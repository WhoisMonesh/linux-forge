```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-images.conf
ProxyPass /images http://127.0.0.1:9240/images
ProxyPassReverse /images http://127.0.0.1:9240/images
EOF
```
