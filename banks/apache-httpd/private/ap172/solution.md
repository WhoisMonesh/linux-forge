```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/maps-ssl.conf
<VirtualHost *:443>
    ServerName maps.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/maps.crt
    SSLCertificateKeyFile /etc/ssl/private/maps.key
</VirtualHost>
EOF
```
