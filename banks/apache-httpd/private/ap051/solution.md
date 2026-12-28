```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mail.conf
<VirtualHost *:80>
    ServerName mail.corp.internal
    DocumentRoot /var/www/mail
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/mail.conf /etc/apache2/sites-enabled/mail.conf && apachectl configtest
```
