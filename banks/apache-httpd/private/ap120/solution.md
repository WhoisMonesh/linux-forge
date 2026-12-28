```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-partner.conf
ProxyPass /partner http://127.0.0.1:9259/partner
ProxyPassReverse /partner http://127.0.0.1:9259/partner
EOF
```
