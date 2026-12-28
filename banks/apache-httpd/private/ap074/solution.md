```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-chat.conf
ProxyPass /chat http://127.0.0.1:9213/chat
ProxyPassReverse /chat http://127.0.0.1:9213/chat
EOF
```
