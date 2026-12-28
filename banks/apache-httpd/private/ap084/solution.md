```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-erp.conf
ProxyPass /erp http://127.0.0.1:9223/erp
ProxyPassReverse /erp http://127.0.0.1:9223/erp
EOF
```
