```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/api.conf
<VirtualHost *:80>
    ServerName api.corp.internal
    DocumentRoot /var/www/api
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/api.conf /etc/apache2/sites-enabled/api.conf && apachectl configtest
```
