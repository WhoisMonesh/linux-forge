```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-blog.conf
ProxyPass /blog http://127.0.0.1:9208/blog
ProxyPassReverse /blog http://127.0.0.1:9208/blog
EOF
```
