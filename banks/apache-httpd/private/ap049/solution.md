```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/links.conf
<VirtualHost *:80>
    ServerName links.corp.internal
    DocumentRoot /var/www/links
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/links.conf /etc/apache2/sites-enabled/links.conf && apachectl configtest
```
