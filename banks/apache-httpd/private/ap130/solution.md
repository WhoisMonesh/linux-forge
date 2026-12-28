```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/booking-ssl.conf
<VirtualHost *:443>
    ServerName booking.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/booking.crt
    SSLCertificateKeyFile /etc/ssl/private/booking.key
</VirtualHost>
EOF
```
