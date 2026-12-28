```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/crm-ssl.conf
<VirtualHost *:443>
    ServerName crm.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/crm.crt
    SSLCertificateKeyFile /etc/ssl/private/crm.key
</VirtualHost>
EOF
```
