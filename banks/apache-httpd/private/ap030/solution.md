```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/flags.conf
<VirtualHost *:80>
    ServerName flags.corp.internal
    DocumentRoot /var/www/flags
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/flags.conf /etc/apache2/sites-enabled/flags.conf && apachectl configtest
```
