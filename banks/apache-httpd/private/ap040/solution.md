```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/identity.conf
<VirtualHost *:80>
    ServerName identity.corp.internal
    DocumentRoot /var/www/identity
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/identity.conf /etc/apache2/sites-enabled/identity.conf && apachectl configtest
```
