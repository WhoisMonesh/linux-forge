```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/email.conf
<VirtualHost *:80>
    ServerName email.corp.internal
    DocumentRoot /var/www/email
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/email.conf /etc/apache2/sites-enabled/email.conf && apachectl configtest
```
