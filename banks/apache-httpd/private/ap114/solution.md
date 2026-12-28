```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-members.conf
ProxyPass /members http://127.0.0.1:9253/members
ProxyPassReverse /members http://127.0.0.1:9253/members
EOF
```
