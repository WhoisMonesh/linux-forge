```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/media-ssl.conf
<VirtualHost *:443>
    ServerName media.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/media.crt
    SSLCertificateKeyFile /etc/ssl/private/media.key
</VirtualHost>
EOF
```
