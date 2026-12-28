```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-flags.conf
ProxyPass /flags http://127.0.0.1:9229/flags
ProxyPassReverse /flags http://127.0.0.1:9229/flags
EOF
```
