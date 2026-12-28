```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-gateway.conf
ProxyPass /gateway http://127.0.0.1:9233/gateway
ProxyPassReverse /gateway http://127.0.0.1:9233/gateway
EOF
```
