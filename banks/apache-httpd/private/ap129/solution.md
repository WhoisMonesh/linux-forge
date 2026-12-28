```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/blog-ssl.conf
<VirtualHost *:443>
    ServerName blog.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/blog.crt
    SSLCertificateKeyFile /etc/ssl/private/blog.key
</VirtualHost>
EOF
```
