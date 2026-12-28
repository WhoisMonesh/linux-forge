```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/gateway.conf
<VirtualHost *:80>
    ServerName gateway.corp.internal
    DocumentRoot /var/www/gateway
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/gateway.conf /etc/apache2/sites-enabled/gateway.conf && apachectl configtest
```
