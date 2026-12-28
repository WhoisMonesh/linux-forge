```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/gateway-ssl.conf
<VirtualHost *:443>
    ServerName gateway.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/gateway.crt
    SSLCertificateKeyFile /etc/ssl/private/gateway.key
</VirtualHost>
EOF
```
