```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/kiosk.conf
<VirtualHost *:80>
    ServerName kiosk.corp.internal
    DocumentRoot /var/www/kiosk
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/kiosk.conf /etc/apache2/sites-enabled/kiosk.conf && apachectl configtest
```
