```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-maps.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^maps\.corp\.internal$
RewriteRule ^/(.*)$ https://maps.corp.internal/$1 [R=301,L]
EOF
```
