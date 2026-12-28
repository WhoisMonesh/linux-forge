```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-catalog.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^catalog\.corp\.internal$
RewriteRule ^/(.*)$ https://catalog.corp.internal/$1 [R=301,L]
EOF
```
