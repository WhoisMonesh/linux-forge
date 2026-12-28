```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-dashboard.conf
ProxyPass /dashboard http://127.0.0.1:9218/dashboard
ProxyPassReverse /dashboard http://127.0.0.1:9218/dashboard
EOF
```
