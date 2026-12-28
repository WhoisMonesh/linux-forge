```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-feed.conf
ProxyPass /feed http://127.0.0.1:9226/feed
ProxyPassReverse /feed http://127.0.0.1:9226/feed
EOF
```
