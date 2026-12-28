```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/data-ssl.conf
<VirtualHost *:443>
    ServerName data.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/data.crt
    SSLCertificateKeyFile /etc/ssl/private/data.key
</VirtualHost>
EOF
```
