```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cart.conf
<VirtualHost *:80>
    ServerName cart.corp.internal
    DocumentRoot /var/www/cart
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/cart.conf /etc/apache2/sites-enabled/cart.conf && apachectl configtest
```
