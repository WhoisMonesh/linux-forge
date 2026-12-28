```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/feed.conf
<VirtualHost *:80>
    ServerName feed.corp.internal
    DocumentRoot /var/www/feed
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/feed.conf /etc/apache2/sites-enabled/feed.conf && apachectl configtest
```
