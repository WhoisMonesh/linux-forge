```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/downloads.conf
<VirtualHost *:80>
    ServerName downloads.corp.internal
    DocumentRoot /var/www/downloads
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/downloads.conf /etc/apache2/sites-enabled/downloads.conf && apachectl configtest
```
