```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/ledger.conf
<VirtualHost *:80>
    ServerName ledger.corp.internal
    DocumentRoot /var/www/ledger
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/ledger.conf /etc/apache2/sites-enabled/ledger.conf && apachectl configtest
```
