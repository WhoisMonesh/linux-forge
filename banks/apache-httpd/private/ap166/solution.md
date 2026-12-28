```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/kiosk-ssl.conf
<VirtualHost *:443>
    ServerName kiosk.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/kiosk.crt
    SSLCertificateKeyFile /etc/ssl/private/kiosk.key
</VirtualHost>
EOF
```
