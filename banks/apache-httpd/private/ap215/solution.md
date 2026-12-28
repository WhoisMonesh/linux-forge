```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-geo.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^geo\.corp\.internal$
RewriteRule ^/(.*)$ https://geo.corp.internal/$1 [R=301,L]
EOF
```
