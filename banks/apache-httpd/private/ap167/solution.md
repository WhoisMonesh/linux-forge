```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/ledger-ssl.conf
<VirtualHost *:443>
    ServerName ledger.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/ledger.crt
    SSLCertificateKeyFile /etc/ssl/private/ledger.key
</VirtualHost>
EOF
```
