```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-identity.conf
ProxyPass /identity http://127.0.0.1:9239/identity
ProxyPassReverse /identity http://127.0.0.1:9239/identity
EOF
```
