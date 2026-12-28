```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cdn.conf
ProxyPass /cdn http://127.0.0.1:9212/cdn
ProxyPassReverse /cdn http://127.0.0.1:9212/cdn
EOF
```
