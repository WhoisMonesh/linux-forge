```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/checkout-ssl.conf
<VirtualHost *:443>
    ServerName checkout.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/checkout.crt
    SSLCertificateKeyFile /etc/ssl/private/checkout.key
</VirtualHost>
EOF
```
