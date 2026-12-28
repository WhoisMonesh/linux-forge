```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-analytics.conf
ProxyPass /analytics http://127.0.0.1:9202/analytics
ProxyPassReverse /analytics http://127.0.0.1:9202/analytics
EOF
```
