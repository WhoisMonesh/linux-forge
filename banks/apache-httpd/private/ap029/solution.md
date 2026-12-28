```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/finance.conf
<VirtualHost *:80>
    ServerName finance.corp.internal
    DocumentRoot /var/www/finance
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/finance.conf /etc/apache2/sites-enabled/finance.conf && apachectl configtest
```
