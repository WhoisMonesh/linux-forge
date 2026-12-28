```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/events.conf
<VirtualHost *:80>
    ServerName events.corp.internal
    DocumentRoot /var/www/events
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/events.conf /etc/apache2/sites-enabled/events.conf && apachectl configtest
```
