```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/docs.conf
<VirtualHost *:80>
    ServerName docs.corp.internal
    DocumentRoot /var/www/docs
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/docs.conf /etc/apache2/sites-enabled/docs.conf && apachectl configtest
```
