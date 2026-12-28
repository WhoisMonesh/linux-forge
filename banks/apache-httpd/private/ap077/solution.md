```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-config.conf
ProxyPass /config http://127.0.0.1:9216/config
ProxyPassReverse /config http://127.0.0.1:9216/config
EOF
```
