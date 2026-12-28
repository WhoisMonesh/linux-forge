```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/geo-ssl.conf
<VirtualHost *:443>
    ServerName geo.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/geo.crt
    SSLCertificateKeyFile /etc/ssl/private/geo.key
</VirtualHost>
EOF
```
