```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/links-ssl.conf
<VirtualHost *:443>
    ServerName links.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/links.crt
    SSLCertificateKeyFile /etc/ssl/private/links.key
</VirtualHost>
EOF
```
