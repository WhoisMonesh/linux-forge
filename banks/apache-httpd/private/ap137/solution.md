```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/config-ssl.conf
<VirtualHost *:443>
    ServerName config.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/config.crt
    SSLCertificateKeyFile /etc/ssl/private/config.key
</VirtualHost>
EOF
```
