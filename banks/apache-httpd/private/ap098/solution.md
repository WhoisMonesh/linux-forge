```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-helpdesk.conf
ProxyPass /helpdesk http://127.0.0.1:9237/helpdesk
ProxyPassReverse /helpdesk http://127.0.0.1:9237/helpdesk
EOF
```
