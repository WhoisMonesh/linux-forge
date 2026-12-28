```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/inventory-ssl.conf
<VirtualHost *:443>
    ServerName inventory.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/inventory.crt
    SSLCertificateKeyFile /etc/ssl/private/inventory.key
</VirtualHost>
EOF
```
