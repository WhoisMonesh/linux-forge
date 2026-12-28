```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-billing.conf
ProxyPass /billing http://127.0.0.1:9207/billing
ProxyPassReverse /billing http://127.0.0.1:9207/billing
EOF
```
