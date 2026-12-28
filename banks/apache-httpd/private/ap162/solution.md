```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/ingest-ssl.conf
<VirtualHost *:443>
    ServerName ingest.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/ingest.crt
    SSLCertificateKeyFile /etc/ssl/private/ingest.key
</VirtualHost>
EOF
```
