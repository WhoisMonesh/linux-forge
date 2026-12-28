```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/notify.conf
<VirtualHost *:80>
    ServerName notify.corp.internal
    DocumentRoot /var/www/notify
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/notify.conf /etc/apache2/sites-enabled/notify.conf && apachectl configtest
```
