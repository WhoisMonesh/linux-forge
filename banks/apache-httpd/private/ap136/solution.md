```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cms-ssl.conf
<VirtualHost *:443>
    ServerName cms.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/cms.crt
    SSLCertificateKeyFile /etc/ssl/private/cms.key
</VirtualHost>
EOF
```
