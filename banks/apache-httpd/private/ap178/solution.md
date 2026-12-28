```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/oauth-ssl.conf
<VirtualHost *:443>
    ServerName oauth.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/oauth.crt
    SSLCertificateKeyFile /etc/ssl/private/oauth.key
</VirtualHost>
EOF
```
