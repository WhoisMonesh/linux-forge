```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/partner-ssl.conf
<VirtualHost *:443>
    ServerName partner.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/partner.crt
    SSLCertificateKeyFile /etc/ssl/private/partner.key
</VirtualHost>
EOF
```
