```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-graphql.conf
ProxyPass /graphql http://127.0.0.1:9235/graphql
ProxyPassReverse /graphql http://127.0.0.1:9235/graphql
EOF
```
