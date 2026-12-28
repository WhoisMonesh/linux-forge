```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/billing-ssl.conf
<VirtualHost *:443>
    ServerName billing.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/billing.crt
    SSLCertificateKeyFile /etc/ssl/private/billing.key
</VirtualHost>
EOF
```
