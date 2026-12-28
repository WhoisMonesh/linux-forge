```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forms-ssl.conf
<VirtualHost *:443>
    ServerName forms.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/forms.crt
    SSLCertificateKeyFile /etc/ssl/private/forms.key
</VirtualHost>
EOF
```
