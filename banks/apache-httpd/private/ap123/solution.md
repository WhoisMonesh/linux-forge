```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/analytics-ssl.conf
<VirtualHost *:443>
    ServerName analytics.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/analytics.crt
    SSLCertificateKeyFile /etc/ssl/private/analytics.key
</VirtualHost>
EOF
```
