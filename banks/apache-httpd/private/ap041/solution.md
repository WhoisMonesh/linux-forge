```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/images.conf
<VirtualHost *:80>
    ServerName images.corp.internal
    DocumentRoot /var/www/images
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/images.conf /etc/apache2/sites-enabled/images.conf && apachectl configtest
```
