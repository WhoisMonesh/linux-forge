```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/ingest.conf
<VirtualHost *:80>
    ServerName ingest.corp.internal
    DocumentRoot /var/www/ingest
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/ingest.conf /etc/apache2/sites-enabled/ingest.conf && apachectl configtest
```
