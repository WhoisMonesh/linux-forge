```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/erp-ssl.conf
<VirtualHost *:443>
    ServerName erp.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/erp.crt
    SSLCertificateKeyFile /etc/ssl/private/erp.key
</VirtualHost>
EOF
```
