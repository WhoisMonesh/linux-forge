```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/events-ssl.conf
<VirtualHost *:443>
    ServerName events.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/events.crt
    SSLCertificateKeyFile /etc/ssl/private/events.key
</VirtualHost>
EOF
```
