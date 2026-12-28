```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/oauth.conf
<VirtualHost *:80>
    ServerName oauth.corp.internal
    DocumentRoot /var/www/oauth
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/oauth.conf /etc/apache2/sites-enabled/oauth.conf && apachectl configtest
```
