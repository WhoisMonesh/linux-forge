```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forum-ssl.conf
<VirtualHost *:443>
    ServerName forum.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/forum.crt
    SSLCertificateKeyFile /etc/ssl/private/forum.key
</VirtualHost>
EOF
```
