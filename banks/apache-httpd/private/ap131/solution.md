```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cart-ssl.conf
<VirtualHost *:443>
    ServerName cart.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/cart.crt
    SSLCertificateKeyFile /etc/ssl/private/cart.key
</VirtualHost>
EOF
```
