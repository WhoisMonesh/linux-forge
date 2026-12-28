```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/export.conf
<VirtualHost *:80>
    ServerName export.corp.internal
    DocumentRoot /var/www/export
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/export.conf /etc/apache2/sites-enabled/export.conf && apachectl configtest
```
