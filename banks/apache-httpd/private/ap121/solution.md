```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/accounts-ssl.conf
<VirtualHost *:443>
    ServerName accounts.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/accounts.crt
    SSLCertificateKeyFile /etc/ssl/private/accounts.key
</VirtualHost>
EOF
```
