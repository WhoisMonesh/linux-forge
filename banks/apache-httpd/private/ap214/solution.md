```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-gateway.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^gateway\.corp\.internal$
RewriteRule ^/(.*)$ https://gateway.corp.internal/$1 [R=301,L]
EOF
```
