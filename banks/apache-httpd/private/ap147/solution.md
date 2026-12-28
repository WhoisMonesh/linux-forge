```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/feed-ssl.conf
<VirtualHost *:443>
    ServerName feed.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/feed.crt
    SSLCertificateKeyFile /etc/ssl/private/feed.key
</VirtualHost>
EOF
```
