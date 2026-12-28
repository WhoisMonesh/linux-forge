```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/analytics.conf
<VirtualHost *:80>
    ServerName analytics.corp.internal
    DocumentRoot /var/www/analytics
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/analytics.conf /etc/apache2/sites-enabled/analytics.conf && apachectl configtest
```
