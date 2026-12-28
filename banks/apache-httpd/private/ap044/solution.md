```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/invoice.conf
<VirtualHost *:80>
    ServerName invoice.corp.internal
    DocumentRoot /var/www/invoice
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/invoice.conf /etc/apache2/sites-enabled/invoice.conf && apachectl configtest
```
