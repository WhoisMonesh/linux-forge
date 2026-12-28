```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/geo.conf
<VirtualHost *:80>
    ServerName geo.corp.internal
    DocumentRoot /var/www/geo
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/geo.conf /etc/apache2/sites-enabled/geo.conf && apachectl configtest
```
