```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/notify-ssl.conf
<VirtualHost *:443>
    ServerName notify.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/notify.crt
    SSLCertificateKeyFile /etc/ssl/private/notify.key
</VirtualHost>
EOF
```
