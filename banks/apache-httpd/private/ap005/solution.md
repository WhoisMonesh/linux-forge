```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/assets.conf
<VirtualHost *:80>
    ServerName assets.corp.internal
    DocumentRoot /var/www/assets
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/assets.conf /etc/apache2/sites-enabled/assets.conf && apachectl configtest
```
