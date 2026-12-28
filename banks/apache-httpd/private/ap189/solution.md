```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-blog.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^blog\.corp\.internal$
RewriteRule ^/(.*)$ https://blog.corp.internal/$1 [R=301,L]
EOF
```
