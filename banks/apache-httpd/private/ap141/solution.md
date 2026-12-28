```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/docs-ssl.conf
<VirtualHost *:443>
    ServerName docs.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/docs.crt
    SSLCertificateKeyFile /etc/ssl/private/docs.key
</VirtualHost>
EOF
```
