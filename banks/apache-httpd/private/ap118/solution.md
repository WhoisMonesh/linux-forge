```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-oauth.conf
ProxyPass /oauth http://127.0.0.1:9257/oauth
ProxyPassReverse /oauth http://127.0.0.1:9257/oauth
EOF
```
