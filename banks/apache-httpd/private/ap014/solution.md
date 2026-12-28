```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/chat.conf
<VirtualHost *:80>
    ServerName chat.corp.internal
    DocumentRoot /var/www/chat
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/chat.conf /etc/apache2/sites-enabled/chat.conf && apachectl configtest
```
