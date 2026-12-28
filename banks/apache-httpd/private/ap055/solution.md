```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/metrics.conf
<VirtualHost *:80>
    ServerName metrics.corp.internal
    DocumentRoot /var/www/metrics
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/metrics.conf /etc/apache2/sites-enabled/metrics.conf && apachectl configtest
```
