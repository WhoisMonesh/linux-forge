```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/fraud.conf
<VirtualHost *:80>
    ServerName fraud.corp.internal
    DocumentRoot /var/www/fraud
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/fraud.conf /etc/apache2/sites-enabled/fraud.conf && apachectl configtest
```
