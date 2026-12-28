```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-assets.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^assets\.corp\.internal$
RewriteRule ^/(.*)$ https://assets.corp.internal/$1 [R=301,L]
EOF
```
