```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/export-ssl.conf
<VirtualHost *:443>
    ServerName export.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/export.crt
    SSLCertificateKeyFile /etc/ssl/private/export.key
</VirtualHost>
EOF
```
