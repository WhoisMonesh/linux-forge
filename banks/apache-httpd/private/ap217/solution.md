```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-grpc.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^grpc\.corp\.internal$
RewriteRule ^/(.*)$ https://grpc.corp.internal/$1 [R=301,L]
EOF
```
