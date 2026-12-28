```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forum.conf
<VirtualHost *:80>
    ServerName forum.corp.internal
    DocumentRoot /var/www/forum
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/forum.conf /etc/apache2/sites-enabled/forum.conf && apachectl configtest
```
