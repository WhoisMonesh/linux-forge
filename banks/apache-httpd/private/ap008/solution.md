```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/billing.conf
<VirtualHost *:80>
    ServerName billing.corp.internal
    DocumentRoot /var/www/billing
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/billing.conf /etc/apache2/sites-enabled/billing.conf && apachectl configtest
```
