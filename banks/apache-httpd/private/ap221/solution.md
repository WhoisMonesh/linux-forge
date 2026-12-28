```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-images.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^images\.corp\.internal$
RewriteRule ^/(.*)$ https://images.corp.internal/$1 [R=301,L]
EOF
```
