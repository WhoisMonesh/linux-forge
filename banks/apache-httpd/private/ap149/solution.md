```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/finance-ssl.conf
<VirtualHost *:443>
    ServerName finance.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/finance.crt
    SSLCertificateKeyFile /etc/ssl/private/finance.key
</VirtualHost>
EOF
```
