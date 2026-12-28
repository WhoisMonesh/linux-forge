```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/files-ssl.conf
<VirtualHost *:443>
    ServerName files.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/files.crt
    SSLCertificateKeyFile /etc/ssl/private/files.key
</VirtualHost>
EOF
```
