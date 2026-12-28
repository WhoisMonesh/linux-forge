```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-files.conf
ProxyPass /files http://127.0.0.1:9227/files
ProxyPassReverse /files http://127.0.0.1:9227/files
EOF
```
