```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-forum.conf
ProxyPass /forum http://127.0.0.1:9231/forum
ProxyPassReverse /forum http://127.0.0.1:9231/forum
EOF
```
