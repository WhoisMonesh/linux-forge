```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mobile-ssl.conf
<VirtualHost *:443>
    ServerName mobile.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/mobile.crt
    SSLCertificateKeyFile /etc/ssl/private/mobile.key
</VirtualHost>
EOF
```
