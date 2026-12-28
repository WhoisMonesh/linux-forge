```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/admin-ssl.conf
<VirtualHost *:443>
    ServerName admin.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/admin.crt
    SSLCertificateKeyFile /etc/ssl/private/admin.key
</VirtualHost>
EOF
```
