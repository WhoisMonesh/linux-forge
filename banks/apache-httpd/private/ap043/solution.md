```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/inventory.conf
<VirtualHost *:80>
    ServerName inventory.corp.internal
    DocumentRoot /var/www/inventory
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/inventory.conf /etc/apache2/sites-enabled/inventory.conf && apachectl configtest
```
