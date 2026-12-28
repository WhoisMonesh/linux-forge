```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/helpdesk.conf
<VirtualHost *:80>
    ServerName helpdesk.corp.internal
    DocumentRoot /var/www/helpdesk
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/helpdesk.conf /etc/apache2/sites-enabled/helpdesk.conf && apachectl configtest
```
