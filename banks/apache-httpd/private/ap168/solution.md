```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/legal-ssl.conf
<VirtualHost *:443>
    ServerName legal.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/legal.crt
    SSLCertificateKeyFile /etc/ssl/private/legal.key
</VirtualHost>
EOF
```
