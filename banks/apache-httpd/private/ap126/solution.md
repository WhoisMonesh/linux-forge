```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/audit-ssl.conf
<VirtualHost *:443>
    ServerName audit.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/audit.crt
    SSLCertificateKeyFile /etc/ssl/private/audit.key
</VirtualHost>
EOF
```
