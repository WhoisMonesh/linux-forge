```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/graphql.conf
<VirtualHost *:80>
    ServerName graphql.corp.internal
    DocumentRoot /var/www/graphql
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/graphql.conf /etc/apache2/sites-enabled/graphql.conf && apachectl configtest
```
