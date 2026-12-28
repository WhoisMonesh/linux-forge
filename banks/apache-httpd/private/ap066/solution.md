```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-audit.conf
ProxyPass /audit http://127.0.0.1:9205/audit
ProxyPassReverse /audit http://127.0.0.1:9205/audit
EOF
```
