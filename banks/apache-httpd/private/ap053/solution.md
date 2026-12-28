```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/media.conf
<VirtualHost *:80>
    ServerName media.corp.internal
    DocumentRoot /var/www/media
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/media.conf /etc/apache2/sites-enabled/media.conf && apachectl configtest
```
