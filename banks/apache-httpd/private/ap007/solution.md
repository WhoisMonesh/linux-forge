```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/auth.conf
<VirtualHost *:80>
    ServerName auth.corp.internal
    DocumentRoot /var/www/auth
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/auth.conf /etc/apache2/sites-enabled/auth.conf && apachectl configtest
```
