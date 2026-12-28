```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/assets-ssl.conf
<VirtualHost *:443>
    ServerName assets.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/assets.crt
    SSLCertificateKeyFile /etc/ssl/private/assets.key
</VirtualHost>
EOF
```
