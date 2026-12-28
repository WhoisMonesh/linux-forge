```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/crm.conf
<VirtualHost *:80>
    ServerName crm.corp.internal
    DocumentRoot /var/www/crm
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/crm.conf /etc/apache2/sites-enabled/crm.conf && apachectl configtest
```
