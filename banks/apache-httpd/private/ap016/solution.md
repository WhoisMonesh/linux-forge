```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cms.conf
<VirtualHost *:80>
    ServerName cms.corp.internal
    DocumentRoot /var/www/cms
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/cms.conf /etc/apache2/sites-enabled/cms.conf && apachectl configtest
```
