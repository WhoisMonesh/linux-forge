```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mail-ssl.conf
<VirtualHost *:443>
    ServerName mail.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/mail.crt
    SSLCertificateKeyFile /etc/ssl/private/mail.key
</VirtualHost>
EOF
```
