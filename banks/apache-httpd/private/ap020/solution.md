```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/data.conf
<VirtualHost *:80>
    ServerName data.corp.internal
    DocumentRoot /var/www/data
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/data.conf /etc/apache2/sites-enabled/data.conf && apachectl configtest
```
