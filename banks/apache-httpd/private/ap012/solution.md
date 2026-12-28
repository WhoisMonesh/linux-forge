```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/catalog.conf
<VirtualHost *:80>
    ServerName catalog.corp.internal
    DocumentRoot /var/www/catalog
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/catalog.conf /etc/apache2/sites-enabled/catalog.conf && apachectl configtest
```
