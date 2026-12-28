```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/images-ssl.conf
<VirtualHost *:443>
    ServerName images.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/images.crt
    SSLCertificateKeyFile /etc/ssl/private/images.key
</VirtualHost>
EOF
```
