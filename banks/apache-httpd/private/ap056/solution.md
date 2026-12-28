```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mobile.conf
<VirtualHost *:80>
    ServerName mobile.corp.internal
    DocumentRoot /var/www/mobile
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/mobile.conf /etc/apache2/sites-enabled/mobile.conf && apachectl configtest
```
