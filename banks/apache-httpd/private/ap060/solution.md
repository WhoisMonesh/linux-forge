```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/partner.conf
<VirtualHost *:80>
    ServerName partner.corp.internal
    DocumentRoot /var/www/partner
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/partner.conf /etc/apache2/sites-enabled/partner.conf && apachectl configtest
```
