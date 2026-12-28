```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/loyalty.conf
<VirtualHost *:80>
    ServerName loyalty.corp.internal
    DocumentRoot /var/www/loyalty
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/loyalty.conf /etc/apache2/sites-enabled/loyalty.conf && apachectl configtest
```
