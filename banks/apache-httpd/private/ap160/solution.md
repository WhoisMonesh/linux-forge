```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/identity-ssl.conf
<VirtualHost *:443>
    ServerName identity.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/identity.crt
    SSLCertificateKeyFile /etc/ssl/private/identity.key
</VirtualHost>
EOF
```
