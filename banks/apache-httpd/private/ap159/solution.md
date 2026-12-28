```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/hr-ssl.conf
<VirtualHost *:443>
    ServerName hr.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/hr.crt
    SSLCertificateKeyFile /etc/ssl/private/hr.key
</VirtualHost>
EOF
```
