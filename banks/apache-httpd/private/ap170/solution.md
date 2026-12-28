```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/loyalty-ssl.conf
<VirtualHost *:443>
    ServerName loyalty.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/loyalty.crt
    SSLCertificateKeyFile /etc/ssl/private/loyalty.key
</VirtualHost>
EOF
```
