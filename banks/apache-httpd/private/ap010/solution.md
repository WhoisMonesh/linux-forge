```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/booking.conf
<VirtualHost *:80>
    ServerName booking.corp.internal
    DocumentRoot /var/www/booking
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/booking.conf /etc/apache2/sites-enabled/booking.conf && apachectl configtest
```
