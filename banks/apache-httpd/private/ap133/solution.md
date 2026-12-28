```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cdn-ssl.conf
<VirtualHost *:443>
    ServerName cdn.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/cdn.crt
    SSLCertificateKeyFile /etc/ssl/private/cdn.key
</VirtualHost>
EOF
```
