```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/files.conf
<VirtualHost *:80>
    ServerName files.corp.internal
    DocumentRoot /var/www/files
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/files.conf /etc/apache2/sites-enabled/files.conf && apachectl configtest
```
