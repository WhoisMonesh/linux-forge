```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/admin.conf
<VirtualHost *:80>
    ServerName admin.corp.internal
    DocumentRoot /var/www/admin
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/admin.conf /etc/apache2/sites-enabled/admin.conf && apachectl configtest
```
