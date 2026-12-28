```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/erp.conf
<VirtualHost *:80>
    ServerName erp.corp.internal
    DocumentRoot /var/www/erp
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/erp.conf /etc/apache2/sites-enabled/erp.conf && apachectl configtest
```
