```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/dashboard-ssl.conf
<VirtualHost *:443>
    ServerName dashboard.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/dashboard.crt
    SSLCertificateKeyFile /etc/ssl/private/dashboard.key
</VirtualHost>
EOF
```
