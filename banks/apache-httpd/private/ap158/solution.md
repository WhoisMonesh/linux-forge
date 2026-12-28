```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/helpdesk-ssl.conf
<VirtualHost *:443>
    ServerName helpdesk.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/helpdesk.crt
    SSLCertificateKeyFile /etc/ssl/private/helpdesk.key
</VirtualHost>
EOF
```
