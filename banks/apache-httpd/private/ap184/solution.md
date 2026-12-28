```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-api.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^api\.corp\.internal$
RewriteRule ^/(.*)$ https://api.corp.internal/$1 [R=301,L]
EOF
```
