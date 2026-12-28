```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/catalog-ssl.conf
<VirtualHost *:443>
    ServerName catalog.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/catalog.crt
    SSLCertificateKeyFile /etc/ssl/private/catalog.key
</VirtualHost>
EOF
```
