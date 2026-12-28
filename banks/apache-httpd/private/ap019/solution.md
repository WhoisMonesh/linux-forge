```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/dashboard.conf
<VirtualHost *:80>
    ServerName dashboard.corp.internal
    DocumentRoot /var/www/dashboard
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/dashboard.conf /etc/apache2/sites-enabled/dashboard.conf && apachectl configtest
```
