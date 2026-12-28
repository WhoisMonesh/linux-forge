```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/orders-ssl.conf
<VirtualHost *:443>
    ServerName orders.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/orders.crt
    SSLCertificateKeyFile /etc/ssl/private/orders.key
</VirtualHost>
EOF
```
