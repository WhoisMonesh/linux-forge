```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forms.conf
<VirtualHost *:80>
    ServerName forms.corp.internal
    DocumentRoot /var/www/forms
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/forms.conf /etc/apache2/sites-enabled/forms.conf && apachectl configtest
```
