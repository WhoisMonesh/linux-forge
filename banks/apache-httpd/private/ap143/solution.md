```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/email-ssl.conf
<VirtualHost *:443>
    ServerName email.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/email.crt
    SSLCertificateKeyFile /etc/ssl/private/email.key
</VirtualHost>
EOF
```
