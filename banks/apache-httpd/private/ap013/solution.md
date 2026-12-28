```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cdn.conf
<VirtualHost *:80>
    ServerName cdn.corp.internal
    DocumentRoot /var/www/cdn
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/cdn.conf /etc/apache2/sites-enabled/cdn.conf && apachectl configtest
```
