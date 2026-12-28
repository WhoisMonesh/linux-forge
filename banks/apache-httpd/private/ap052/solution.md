```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/maps.conf
<VirtualHost *:80>
    ServerName maps.corp.internal
    DocumentRoot /var/www/maps
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/maps.conf /etc/apache2/sites-enabled/maps.conf && apachectl configtest
```
