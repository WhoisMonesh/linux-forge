```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/audit.conf
<VirtualHost *:80>
    ServerName audit.corp.internal
    DocumentRoot /var/www/audit
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/audit.conf /etc/apache2/sites-enabled/audit.conf && apachectl configtest
```
