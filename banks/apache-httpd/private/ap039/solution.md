```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/hr.conf
<VirtualHost *:80>
    ServerName hr.corp.internal
    DocumentRoot /var/www/hr
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/hr.conf /etc/apache2/sites-enabled/hr.conf && apachectl configtest
```
