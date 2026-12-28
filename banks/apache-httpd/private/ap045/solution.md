```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/jobs.conf
<VirtualHost *:80>
    ServerName jobs.corp.internal
    DocumentRoot /var/www/jobs
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/jobs.conf /etc/apache2/sites-enabled/jobs.conf && apachectl configtest
```
