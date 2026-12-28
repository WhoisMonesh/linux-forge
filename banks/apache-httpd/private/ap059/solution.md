```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/orders.conf
<VirtualHost *:80>
    ServerName orders.corp.internal
    DocumentRoot /var/www/orders
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/orders.conf /etc/apache2/sites-enabled/orders.conf && apachectl configtest
```
