```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/flags-ssl.conf
<VirtualHost *:443>
    ServerName flags.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/flags.crt
    SSLCertificateKeyFile /etc/ssl/private/flags.key
</VirtualHost>
EOF
```
