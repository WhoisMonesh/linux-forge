```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-cdn.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^cdn\.corp\.internal$
RewriteRule ^/(.*)$ https://cdn.corp.internal/$1 [R=301,L]
EOF
```
