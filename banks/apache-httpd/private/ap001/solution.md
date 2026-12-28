```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/accounts.conf
<VirtualHost *:80>
    ServerName accounts.corp.internal
    DocumentRoot /var/www/accounts
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/accounts.conf /etc/apache2/sites-enabled/accounts.conf && apachectl configtest
```
