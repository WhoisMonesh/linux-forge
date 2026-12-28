```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-links.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^links\.corp\.internal$
RewriteRule ^/(.*)$ https://links.corp.internal/$1 [R=301,L]
EOF
```
