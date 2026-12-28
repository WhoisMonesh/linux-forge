```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/legal.conf
<VirtualHost *:80>
    ServerName legal.corp.internal
    DocumentRoot /var/www/legal
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/legal.conf /etc/apache2/sites-enabled/legal.conf && apachectl configtest
```
