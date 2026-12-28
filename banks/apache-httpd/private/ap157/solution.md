```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/grpc-ssl.conf
<VirtualHost *:443>
    ServerName grpc.corp.internal
    SSLEngine on
    SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1
    SSLCertificateFile /etc/ssl/certs/grpc.crt
    SSLCertificateKeyFile /etc/ssl/private/grpc.key
</VirtualHost>
EOF
```
