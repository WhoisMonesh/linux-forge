```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/blog.conf
<VirtualHost *:80>
    ServerName blog.corp.internal
    DocumentRoot /var/www/blog
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/blog.conf /etc/apache2/sites-enabled/blog.conf && apachectl configtest
```
