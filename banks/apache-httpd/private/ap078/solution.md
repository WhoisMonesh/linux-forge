```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-crm.conf
ProxyPass /crm http://127.0.0.1:9217/crm
ProxyPassReverse /crm http://127.0.0.1:9217/crm
EOF
```
