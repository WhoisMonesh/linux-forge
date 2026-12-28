```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/jobs-ssl.conf
<VirtualHost *:443>
    ServerName jobs.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/jobs.crt
    SSLCertificateKeyFile /etc/ssl/private/jobs.key
</VirtualHost>
EOF
```
