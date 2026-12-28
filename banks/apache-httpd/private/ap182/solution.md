```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-admin.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^admin\.corp\.internal$
RewriteRule ^/(.*)$ https://admin.corp.internal/$1 [R=301,L]
EOF
```
