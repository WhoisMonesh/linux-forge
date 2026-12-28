```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-fraud.conf
ProxyPass /fraud http://127.0.0.1:9232/fraud
ProxyPassReverse /fraud http://127.0.0.1:9232/fraud
EOF
```
