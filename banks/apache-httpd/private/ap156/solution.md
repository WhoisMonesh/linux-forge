```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/graphql-ssl.conf
<VirtualHost *:443>
    ServerName graphql.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/graphql.crt
    SSLCertificateKeyFile /etc/ssl/private/graphql.key
</VirtualHost>
EOF
```
