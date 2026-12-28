```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-docs.conf
ProxyPass /docs http://127.0.0.1:9220/docs
ProxyPassReverse /docs http://127.0.0.1:9220/docs
EOF
```
