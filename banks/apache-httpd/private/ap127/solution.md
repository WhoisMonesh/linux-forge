```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/auth-ssl.conf
<VirtualHost *:443>
    ServerName auth.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/auth.crt
    SSLCertificateKeyFile /etc/ssl/private/auth.key
</VirtualHost>
EOF
```
