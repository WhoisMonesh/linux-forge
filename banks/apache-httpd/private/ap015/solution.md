```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/checkout.conf
<VirtualHost *:80>
    ServerName checkout.corp.internal
    DocumentRoot /var/www/checkout
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/checkout.conf /etc/apache2/sites-enabled/checkout.conf && apachectl configtest
```
