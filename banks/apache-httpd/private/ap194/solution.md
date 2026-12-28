```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-chat.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^chat\.corp\.internal$
RewriteRule ^/(.*)$ https://chat.corp.internal/$1 [R=301,L]
EOF
```
