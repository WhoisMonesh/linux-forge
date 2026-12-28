```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-forms.conf
ProxyPass /forms http://127.0.0.1:9230/forms
ProxyPassReverse /forms http://127.0.0.1:9230/forms
EOF
```
