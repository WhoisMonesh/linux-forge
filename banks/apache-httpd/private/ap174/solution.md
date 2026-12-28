```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/members-ssl.conf
<VirtualHost *:443>
    ServerName members.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/members.crt
    SSLCertificateKeyFile /etc/ssl/private/members.key
</VirtualHost>
EOF
```
