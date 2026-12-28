```bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/grpc.conf
<VirtualHost *:80>
    ServerName grpc.corp.internal
    DocumentRoot /var/www/grpc
</VirtualHost>
EOF
ln -sfn /etc/apache2/sites-available/grpc.conf /etc/apache2/sites-enabled/grpc.conf && apachectl configtest
```
