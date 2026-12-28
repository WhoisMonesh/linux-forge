```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/downloads-ssl.conf
<VirtualHost *:443>
    ServerName downloads.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/downloads.crt
    SSLCertificateKeyFile /etc/ssl/private/downloads.key
</VirtualHost>
EOF
```
